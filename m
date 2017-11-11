From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: quote variables
Date: Sat, 11 Nov 2017 13:09:05 +0000
Message-ID: <31497.rc150383348@nixpkgs.nixlore.dev>
In-Reply-To: <31497.rc150383309@nixpkgs.nixlore.dev>
References: <31497@nixpkgs.nixlore.dev> <31497.rc150383309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31497#discussion_r150383348
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -63,9 +63,9 @@ makeWrapper() {
>              n=$((n + 3))
>              if test -n "$value"; then
>                  if test "$p" = "--suffix"; then
> -                    echo "export $varName=\$$varName\${$varName:+$separator}$value" >> "$wrapper"
> +                    echo "export $varName=\$$varName\${$varName:+'${separator@Q}'}${value@Q}" >> "$wrapper"

Oops, leftover. Fixed.
