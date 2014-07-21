From: "wjlroe" <wjlroe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] README for building the nixos manual
Date: Mon, 21 Jul 2014 15:28:30 +0000
Message-ID: <3335.c49620756@nixpkgs.nixlore.dev>
In-Reply-To: <3335@nixpkgs.nixlore.dev>
References: <3335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3335#issuecomment-49620756
X-GitHub-Login: wjlroe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that building the manual on OS X isn't supported?

``` shell
 % nix-build nixos/release.nix -A manual.x86_64-linux
these derivations will be built:
  /nix/store/418mlk120qmnxz2zka7y4jxl54ggydif-options-db.xml.drv
  /nix/store/q9hbafkx85vjyw328m45v9dv0pagl2vm-nixos-manual.drv
building path(s) `/nix/store/qpbpykgbjvzxv27a2ki7mm56i5712bqz-options-db.xml'
error: a `x86_64-linux' is required to build `/nix/store/418mlk120qmnxz2zka7y4jxl54ggydif-options-db.xml.drv', but I am a `x86_64-darwin'
```

``` shell
 % nix-build nixos/release.nix -A manual.x86_64-darwin
error: attribute `x86_64-darwin' in selection path `manual.x86_64-darwin' not found
```
