From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell breaks if bash is in scope
Date: Sat, 11 Nov 2017 19:47:47 +0000
Message-ID: <29960.c343689567@nixpkgs.nixlore.dev>
In-Reply-To: <29960@nixpkgs.nixlore.dev>
References: <29960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29960#issuecomment-343689567
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I can't reproduce it with `nixUnstable`:
```
[chronos@yegatool:/tmp]$ nix-env -iA nixos.nixUnstable
installing ‘nix-unstable-1.12pre5732_fd10f6f2’
building path(s) ‘/nix/store/wkbfp2anpzcv6b16mr7h97vmr7nqjvs5-user-environment’
created 7 symlinks in user environment

[chronos@yegatool:/tmp]$ nix-shell --version
nix-shell (Nix) 1.12pre5732_fd10f6f2

[chronos@yegatool:/tmp]$ nix-env -i bash
installing 'bash-4.4-p12'

[chronos@yegatool:/tmp]$ nix-shell '<nixpkgs> -p rr
>
```
```
[chronos@yegatool:/tmp]$ nix-env -iA nixos.nixUnstable
installing ‘nix-unstable-1.12pre5732_fd10f6f2’
building path(s) ‘/nix/store/wkbfp2anpzcv6b16mr7h97vmr7nqjvs5-user-environment’
created 7 symlinks in user environment

[chronos@yegatool:/tmp]$ which nix-shell
/home/chronos/.nix-profile/bin/nix-shell

[chronos@yegatool:/tmp]$ nix-shell --version
nix-shell (Nix) 1.12pre5732_fd10f6f2

[chronos@yegatool:/tmp]$ nix-shell -p stdenv

[nix-shell:/tmp]$ nix-shell -p stdenv

[nix-shell:/tmp]$ nix-shell -p stdenv

[nix-shell:/tmp]$ 
```
