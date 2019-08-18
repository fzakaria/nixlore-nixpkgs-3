From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add isELFExec, isELFDyn, fix wrappers
Date: Sun, 18 Aug 2019 10:34:06 +0000
Message-ID: <66725.rc314978841@nixpkgs.nixlore.dev>
In-Reply-To: <66725.rc314949634@nixpkgs.nixlore.dev>
References: <66725@nixpkgs.nixlore.dev> <66725.rc314949634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66725#discussion_r314978841
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -212,6 +212,18 @@ isELF() {
>      if [ "$magic" = $'\177ELF' ]; then return 0; else return 1; fi
>  }
>  
> +# Return success if the specified file is an ELF object
> +# and its e_type is ET_EXEC (executable file)
> +isELFExec() {
> +    grep -ao -P '^\177ELF.{11}\x00\x02' "$1" >/dev/null

It seems impossible to use `read` to read null bytes.
