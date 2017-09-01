From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Overhaul quicklisp-to-nix
Date: Fri, 01 Sep 2017 22:35:27 +0000
Message-ID: <28810.rc136676615@nixpkgs.nixlore.dev>
In-Reply-To: <28810.patch.f0c8027ae351@nixpkgs.nixlore.dev>
References: <28810@nixpkgs.nixlore.dev> <28810.patch.f0c8027ae351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28810#discussion_r136676615
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/define-package.nix b/pkgs/development/lisp-modules/define-package.nix
> @@ -43,11 +46,34 @@ let
> [...]
>      echo '"${clwrapper}/bin/common-lisp.sh" "$@"' >> "$launch_script"
>    '';
> +  moveAsdFiles = ''
> +    find $out/lib/common-lisp/ -name '*.asd' | while read ASD_FILE; do
> +      KEEP_THIS_ASD=0
> +      for ALLOWED_ASD in $asdFilesToKeep; do
> +        ALLOWED_ASD="/$ALLOWED_ASD"
> +        ALLOWED_ASD_LENGTH=${"$"}{#ALLOWED_ASD}

By the way, do you know about escaping by `''`, i.e. `'' x=''${y}''`?
