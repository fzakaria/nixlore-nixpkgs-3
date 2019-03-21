From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomb: remove gpg symlink
Date: Thu, 21 Mar 2019 16:53:32 +0000
Message-ID: <57946.rc267857710@nixpkgs.nixlore.dev>
In-Reply-To: <57946.rc267264892@nixpkgs.nixlore.dev>
References: <57946@nixpkgs.nixlore.dev> <57946.rc267264892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57946#discussion_r267857710
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tomb/default.nix b/pkgs/os-specific/linux/tomb/default.nix
> @@ -28,8 +28,6 @@ stdenv.mkDerivation rec {
>      install -Dm755 tomb       $out/bin/tomb
>      install -Dm644 doc/tomb.1 $out/share/man/man1/tomb.1
>  
> -    ln -s ${gnupg}/bin/gpg $out/bin/gpg

We cannot add `sudo`. It must be provided by the system due to its setuid bit. On NixOS it is in `/run/wrappers/bin/sudo` most other linux distributions have it in `/usr/bin/sudo`. Adding `mkfs` could be done by adding `utillinux`.
