From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xpra: xpra_Xdummy 3.0 crashes
Date: Tue, 21 Apr 2020 19:57:03 +0000
Message-ID: <85694.c617381287@nixpkgs.nixlore.dev>
In-Reply-To: <85694@nixpkgs.nixlore.dev>
References: <85694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85694#issuecomment-617381287
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are dangling symlinks in libfakeXinerama, I think that might be the cause.
```
$ nix-build '<nixpkgs>' -A libfakeXinerama
$ ls -l result/lib
-r-xr-xr-x 2 root root 18080  1 jan  1970 libfakeXinerama.so.1.0
lrwxrwxrwx 3 root root    16  1 jan  1970 libXinerama.so -> libXinerama.so.1
lrwxrwxrwx 3 root root    18  1 jan  1970 libXinerama.so.1 -> libXinerama.so.1.0
```
EDIT: squashed it, PR incoming
