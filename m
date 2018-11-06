From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 18.09: backport nix 2.1.1 -> 2.1.2 -> 2.1.3
Date: Tue, 06 Nov 2018 12:04:12 +0000
Message-ID: <49820.c436229698@nixpkgs.nixlore.dev>
In-Reply-To: <49820@nixpkgs.nixlore.dev>
References: <49820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49820#issuecomment-436229698
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, seems to work:
```bash
$ export NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/9f2e2ee638700fe3b50c17caa9ab25de7e4d3018.tar.gz
$ plugins=$(nix-build --no-out-link "<nixpkgs>" -A nix-plugins)
$ nix run nixpkgs.nix -c nix eval --plugin-files $plugins/lib/nix/plugins '(builtins.extraBuiltins)'
null
```
