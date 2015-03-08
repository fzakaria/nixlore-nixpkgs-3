From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make `nix-env -qa` include unfree packages
Date: Sun, 08 Mar 2015 20:46:29 +0000
Message-ID: <5628.c77773146@nixpkgs.nixlore.dev>
In-Reply-To: <5628@nixpkgs.nixlore.dev>
References: <5628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5628#issuecomment-77773146
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this behavior would be annoying, because even with explicitly disabled `allowUnfree` the user would see a lot of unfree packages. If he tries to install one of those packages (because he doesn't know whether it's free or not), that installation will fail. I think this will push the user to enable `allowUnfree`

What do you think about my idea:
- `nixos-generate-config --root /mnt` should generate a template including `allowUnfree = false;`
- The first use of `nix-env` should generate a basic `~/.nixpkgs/config.nix` including `allowUnfree = false;`  and inform the user about this option (just the first time). Or maybe even better: ask the user whether it should be enabled or not, before generating the initial config.
- Our Nix **and** NixOS docs should point out this option multiple times. I think a good place would be the install and package management section. Not just a simple text like `Allow installing of packages that are distributed under[...]` but also list 1-2 well-known example packages like Skype and inform the user that this option could be harmful (with a reference to a FSF article or anything like that)

bonus:
- `nix-env` could inherit NixOS's `allowUnfree` setting. This would be comfortable for NixOS users who have system wide enabled `allowUnfree`
- an easy to remember option for `nix-env` to temporary allow unfree packages. Maybe something like `nix-env -qAU`? (uppercase `U` for `[U]nfree`)

but of course:
- with _enabled_ `allowUnfree`, `nix-env -qa` should show **all** packages
- with _disabled_ `allowUnfree`, `nix-env -qa` should only show free packages
