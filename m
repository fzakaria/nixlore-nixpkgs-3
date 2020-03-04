From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth: 1.14.10 -> 1.14.11
Date: Wed, 04 Mar 2020 18:01:45 +0000
Message-ID: <81657.c594710949@nixpkgs.nixlore.dev>
In-Reply-To: <81657@nixpkgs.nixlore.dev>
References: <81657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81657#issuecomment-594710949
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

worked fine
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/teto/.cache/nixpkgs-review/pr-81657/build.nix
warning: unknown setting 'experimental-features'
[3 built, 49 copied (345.8 MiB), 57.9 MiB DL]
https://github.com/NixOS/nixpkgs/pull/81657
1 package built:
wesnoth

warning: unknown setting 'experimental-features'
$ nix-shell /home/teto/.cache/nixpkgs-review/pr-81657/shell.nix
warning: unknown setting 'experimental-features'
these paths will be fetched (0.51 MiB download, 2.47 MiB unpacked):
  /nix/store/6wf86wppdpy6hwlv9c7dickvs547n2bv-bash-interactive-4.4-p23-dev
  /nix/store/apah3qkxv6s05rj3rvlliw7gjdfwmi1a-bash-interactive-4.4-p23-doc
  /nix/store/cqdbhg2xv6mql8j80ybk05cz3m9fgi4b-bash-interactive-4.4-p23-man
  /nix/store/g4n1li9q6cg70mg81xlrhb1z4rcrs7ba-bash-interactive-4.4-p23-info
copying path '/nix/store/g4n1li9q6cg70mg81xlrhb1z4rcrs7ba-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/apah3qkxv6s05rj3rvlliw7gjdfwmi1a-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/cqdbhg2xv6mql8j80ybk05cz3m9fgi4b-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/6wf86wppdpy6hwlv9c7dickvs547n2bv-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...

(ins)[nix-shell:~/.cache/nixpkgs-review/pr-81657]$ results/wesnoth/
bin/   share/ 

(ins)[nix-shell:~/.cache/nixpkgs-review/pr-81657]$ results/wesnoth/bin/
wesnoth   wesnothd  

(ins)[nix-shell:~/.cache/nixpkgs-review/pr-81657]$ results/wesnoth/bin/wesnoth
Battle for Wesnoth v1.14.11
Started on Wed Mar  4 20:00:47 2020


Data directory:               /nix/store/dqjp39x9ga6pch012kh1qcdx1qgk6g09-wesnoth-1.14.11/share/wesnoth
User configuration directory: /home/USER/.config/wesnoth
User data directory:          /home/USER/.local/share/wesnoth/1.14
Cache directory:              /home/USER/.cache/wesnoth
Setting mode to 1280x720
Checking lua scripts... ok
```
