From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add generic x86_32 support
Date: Thu, 03 Jan 2019 21:49:05 +0000
Message-ID: <52634.rc245144179@nixpkgs.nixlore.dev>
In-Reply-To: <52634.rc243647214@nixpkgs.nixlore.dev>
References: <52634@nixpkgs.nixlore.dev> <52634.rc243647214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52634#discussion_r245144179
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -12,11 +12,14 @@ let
>      "mipsel-linux"
>  
>      "i686-cygwin" "i686-freebsd" "i686-linux" "i686-netbsd" "i686-openbsd"
> +    "i586-cygwin" "i586-freebsd" "i586-linux" "i586-netbsd" "i586-openbsd"
> +    "i486-cygwin" "i486-freebsd" "i486-linux" "i486-netbsd" "i486-openbsd"
> +    "i386-cygwin" "i386-freebsd" "i386-linux" "i386-netbsd" "i386-openbsd"

I've followed code to see what `doubles.nix` actually does, and... it does almost nothing.  Only `mesaPlatforms` appears to be used AFAICT.  Anyway I will revert all changes to this file and also `for-meta.nix` (which looks 100% dead).
