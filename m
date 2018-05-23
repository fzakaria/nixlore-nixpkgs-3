From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make netrc actually useful
Date: Wed, 23 May 2018 21:14:40 +0000
Message-ID: <41000.c391498641@nixpkgs.nixlore.dev>
In-Reply-To: <41000@nixpkgs.nixlore.dev>
References: <41000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41000#issuecomment-391498641
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh that's very nice to hear! Is there an issue I can subscribe to?

A small sidenote: `builtins.fetchurl` is not executed in parallel while `import <nix/fetchurl.nix>` is. It works quite nicely for the few times I was able to use it.

`NIX_CURL_FLAGS` with `--netrc-file` still requires a netrc file to be available inside the build sandbox. It would be another convincing factor for companies to use Nix instead of most other build systems if we can ensure the builds (or any of its dependencies) aren't sending the credentials to some third party.

That said, please correct me if I'm wrong here, the way to implement `NIX_CURL_FLAGS` is a bit confusing. `nix-daemon` needs to have the `NIX_CURL_FLAGS` set to a netrc file. The netrc file also needs to be defined as a `extra-sandbox-paths` in `nix.conf`. That's quite messy, especially documenting this for OSX (requires editing `/Library/LaunchDaemons/org.nixos.nix-daemon.plist`) as well as most Linux distros (editing the nix-daemon systemd service or something similar). Then I want to restrict permissions of the `netrc` file, but all nixbld users need to be able to access the file.

What would make this more accessible is to configure all of this by default. Set `NIX_CURL_FLAGS` by default to `--netrc-file /etc/nix/netrc` and also set `sandbox-paths` by default to `/etc/nix/netrc`. Does that sound like a viable path to take for now?
