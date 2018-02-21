From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: fix bool handling for empty and zero values
Date: Wed, 21 Feb 2018 16:25:56 +0000
Message-ID: <35266.rc169694840@nixpkgs.nixlore.dev>
In-Reply-To: <35266.rc169693816@nixpkgs.nixlore.dev>
References: <35266@nixpkgs.nixlore.dev> <35266.rc169693816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35266#discussion_r169694840
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/utils.sh b/pkgs/build-support/cc-wrapper/utils.sh
> @@ -25,7 +25,10 @@ mangleVarBool() {
>      for infix in "${role_infixes[@]}"; do
>          local inputVar="${var/+/${infix}}"
>          if [ -v "$inputVar" ]; then
> -            let "${outputVar} |= ${!inputVar}"
> +            local inputValue="${!inputVar}"
> +            # "1" in the end makes `let` return success error code when
> +            # expression itself evaluates to zero.
> +            let "${outputVar} |= ${inputValue:-0}" "1"

The problem with `|| true` is that we cannot distinguish between a syntax error (`inputValue="00ahaha"`) and legitimate zero.
