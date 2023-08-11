From: "aidanhs" <aidanhs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: support phases with buildCommand?
Date: Fri, 11 Aug 2023 18:52:24 +0000
Message-ID: <66826.c1675224338@nixpkgs.nixlore.dev>
In-Reply-To: <66826@nixpkgs.nixlore.dev>
References: <66826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66826#issuecomment-1675224338
X-GitHub-Login: aidanhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to want to add some keywords to this issue for future searchers since I spent two days on this.

buildCommand disabling phases neuters overrideAttrs in a number of ways, including disabling fixupPhase entirely. Because fixupPhase installs setup hooks, you cannot use overrideAttrs to add a setup hook on another package that makes use of buildCommand. This behavior also applies packages that make use of trivial builders like `symlinkJoin`, which nixpkgs-mozilla uses for Rust.

In my case, this means I cannot work around https://github.com/NixOS/nixpkgs/issues/217835 with overrideAttrs of setupHook to set `SYSROOT` explicitly. Instead I have to overrideAttrs on `buildCommand` to manually install the setup hook.

Bits of documentation that could have hypothetically helped on https://nixos.org/manual/nixpkgs/stable/
 - buildCommand as an argument to mkDerivation is not mentioned at all (basically https://github.com/NixOS/nixpkgs/issues/18678), and therefore doesn't mention it disables phases
 - the assorted trivial builders that use `buildCommand` also do not mention they will therefore ignore phases
 - the phases section does not mention that `buildCommand` will disable it all
 - given that the fixup phase is called out as having nix-specific post-processing, I would have also expected a note in that section that `buildCommand` and friends will disable it (since people will have to do post-processing themselves)
 - the top level of the fixup phase section doesn't mention it does anything with setup hooks
 - it's extremely difficult on that page to get a grasp of the title hierarchy when searching through it - a sidebar would have helped me see that `setupHook` is under `fixupPhase` and make the previous point less important
