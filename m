From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Overhaul quicklisp-to-nix
Date: Fri, 01 Sep 2017 22:38:31 +0000
Message-ID: <28810.rc136676918@nixpkgs.nixlore.dev>
In-Reply-To: <28810.patch.f0c8027ae351@nixpkgs.nixlore.dev>
References: <28810@nixpkgs.nixlore.dev> <28810.patch.f0c8027ae351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28810#discussion_r136676918
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/define-package.nix b/pkgs/development/lisp-modules/define-package.nix
> @@ -43,11 +46,34 @@ let
> [...]
> +        ASD_FILE_LENGTH=${"$"}{#ASD_FILE}
> +        ASD_FILE_SUFFIX_INDEX=$(expr "$ASD_FILE_LENGTH" - "$ALLOWED_ASD_LENGTH")
> +        ASD_FILE_SUFFIX_INDEX=$(expr "$ASD_FILE_SUFFIX_INDEX" + 1)
> +        echo $ALLOWED_ASD $ASD_FILE $ASD_FILE_SUFFIX_INDEX $(expr substr "$ASD_FILE" "$ASD_FILE_SUFFIX_INDEX" "$ASD_FILE_LENGTH")
> +        if [ "$(expr substr "$ASD_FILE" "$ASD_FILE_SUFFIX_INDEX" "$ASD_FILE_LENGTH")" == "$ALLOWED_ASD" ]; then
> +          KEEP_THIS_ASD=1
> +          break
> +        fi

Is all the computation to check if `test "$ALLOWED_ASD" = "$(basename "ASD_FILE")"`?
