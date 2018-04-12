From: "rdnetto" <rdnetto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve cross referencing in NixOS Manual
Date: Thu, 12 Apr 2018 23:18:01 +0000
Message-ID: <38831.c380972765@nixpkgs.nixlore.dev>
In-Reply-To: <38831@nixpkgs.nixlore.dev>
References: <38831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38831#issuecomment-380972765
X-GitHub-Login: rdnetto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a script for adding the links? I think it would be best if the links were added during the build, otherwise the files will be quite messy or people will keep forgetting to add the links.

Unfortunately no - they were added by hand.

Automating the process is non-trivial, for the following reasons:
* the tool would need to differentiate between terms which are options and terms which are package names. e.g. `services.postgresql.package` and `pkgs.postgresql96` are defined in different places (and I don't know if the latter always has documentation)
* the tool would need to be capable of parsing Nix, so that it could understand that `foo.bar = { baz = null }` means that the link should reference `foo.bar.baz`
* the tool would need to understand wildcards like `systemd.services._name_.serviceConfig`
* we'd probably need to extend the docbook syntax somehow so that the tool would know which sections to replace, since not all `<programlisting>`s contain Nix, and not all Nix is in `<programlisting>`s
* what dependencies do we consider acceptable for building the manual? Haskell is a good fit for this kind of problem and already has libraries for parsing Nix, but I don't know how maintainable the community would find it

It's not unfeasible, but it's a decent chunk of work. My suggestion is that we start by manually maintaining the links, and figure out how/if we want to automate it.
