From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use Nix-builtin fetchurl where possible
Date: Fri, 01 Jun 2018 22:01:08 +0000
Message-ID: <41147.c394021056@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147#issuecomment-394021056
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we implement this in Nixpkgs? It should just be some string manipulation and a lookup of mirrors.nix.

I don't think we can handle 404's from outside the derivation, but maybe I'm misunderstanding this part?

_EDIT: I think we probably need to add support for mirrors inside Nix itself, however we can already take the first site from the mirrors to make most fetches use the builtin method._

> I'm not sure I understand this. I think we will also have to rewrite builders that do use NIX_CURL_FLAGS though: https://github.com/NixOS/nixpkgs/search?q=NIX_CURL_FLAGS

Yes, that's true. We also need to add options to builtin:fetchurl to support the use-cases of those builders. However, another part is that you can pass `NIX_CURL_FLAGS` to nix and nix-daemon. So if we drop support for `NIX_CURL_FLAGS`, existing users with tooling around `NIX_CURL_FLAGS` might be affected.

I think that is the right way to go though, because `NIX_CURL_FLAGS` leans too much on the interface of the `curl` command-line tool.

> I don't understand what private files have to do with fetchurl usage in nixpkgs. What's wrong with the statusquo exactly?

The [documentation](https://nixos.org/nix/manual/#description-41) mentions to use `netrc-file` for fetching resources that require authorization. However with the current implementation, the `netrc-file` only applies to fetches being handled by Nix/`nix-daemon`. It does not actually apply to `curl` used within derivations (like `fetchurl`).

The most popular way to get a netrc-file used by `fetchurl` is using [`NIX_CURL_FLAGS`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/default.nix#L24-L25). This environment variable can be passed through the command-line nix tool to the derivation. There are 2 problems with this approach.

One problem is that people need to pass it to their command-line tool as well as `nix-daemon`. On OSX `nix-daemon` is called from launchd using [org.nixos.nix-daemon.plist](https://github.com/NixOS/nix/blob/05cb8e5c5a954fa999ac5156cdf19148a05fdb2b/misc/launchd/org.nixos.nix-daemon.plist.in). That file does not supply any `NIX_CURL_FLAGS` that refers to a netrc file. Changing `org.nixos.nix-daemon.plist` is awkward, since the file is defined inside your default Nix profile under root and should move along with upgrades of Nix.

Another problem is that `NIX_CURL_FLAGS` is being used inside the sandbox. That means that any netrc file referred inside the `NIX_CURL_FLAGS` will need to be exposed inside the sandbox. That is certainly possible using `sandbox-paths`, but that would expose all your authorisations to the sandbox. It would be nice if that part could be handled by Nix/nix-daemon, so that the built itself can be safer.

That is why I think it would be nice to move more towards using the methods in Nix to fetch HTTP(S) resources. That way we can make this process less vague for the user, the documentation more consistent and the builds more secure.

> Note that there is unfortunately no way to actually check if builtins:fetchurl is available, as the version of Nix used to evaluate the expressions is not necessarily the same as the version of the nix store builder. Indeed, you can instantiate a derivation on one machine, copy it to another, and build it there... So I'm not sure the version checks gain us much. We should just decide as a community when it's OK for nix 2.0+ store features, like builtins:fetchurl and structured attrs, are OK in nixpkgs.

Hmm, good point. I ran into `builtins:fetchurl` due to [<nix/fetchurl.nix>](https://github.com/NixOS/nix/blob/master/corepkgs/fetchurl.nix), which is being used by [fetchurlBoot](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/boot.nix). So it is already being used to bootstrap tools like curl itself, but I guess those usually are retrieved from cache.nixos.org. Suggestions on how to make such a decision are very welcome. Should I make an issue about plans for Nix < 2.0 deprecation?
