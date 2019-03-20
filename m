From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomb: remove gpg symlink
Date: Wed, 20 Mar 2019 10:52:05 +0000
Message-ID: <57946.rc267280407@nixpkgs.nixlore.dev>
In-Reply-To: <57946.rc267264892@nixpkgs.nixlore.dev>
References: <57946@nixpkgs.nixlore.dev> <57946.rc267264892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57946#discussion_r267280407
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tomb/default.nix b/pkgs/os-specific/linux/tomb/default.nix
> @@ -28,8 +28,6 @@ stdenv.mkDerivation rec {
>      install -Dm755 tomb       $out/bin/tomb
>      install -Dm644 doc/tomb.1 $out/share/man/man1/tomb.1
>  
> -    ln -s ${gnupg}/bin/gpg $out/bin/gpg

Hum, I'm not sure...
If it is then it's already missing [some others](https://github.com/dyne/Tomb/blob/59408b373f14a56d3a8a6dca9fc44e5ddb5f2dad/tomb#L842) like `sudo` and `mkfs`.
