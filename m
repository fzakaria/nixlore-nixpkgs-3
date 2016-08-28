From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kindlegen: init at 2.9
Date: Sun, 28 Aug 2016 12:02:02 +0000
Message-ID: <18057.c242971046@nixpkgs.nixlore.dev>
In-Reply-To: <18057@nixpkgs.nixlore.dev>
References: <18057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18057#issuecomment-242971046
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building locally, it doesn't work for me:

```
[nix-shell:~/projects/nixpkgs]$ nix-build . -A kindlegen
error: Package ‘kindlegen-2.9’ in ‘/home/grahamc/projects/nixpkgs/pkgs/tools/typesetting/kindlegen/default.nix:42’ is not supported on ‘x86_64-linux’, refusing to evaluate.
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build` or any other Nix command you can add
  { allowBroken = true; }
to ~/.nixpkgs/config.nix.


[nix-shell:~/projects/nixpkgs]$ uname -a
Linux NdNdNx 4.7.0 #1-NixOS SMP Sun Jul 24 19:23:50 UTC 2016 x86_64 GNU/Linux
```
