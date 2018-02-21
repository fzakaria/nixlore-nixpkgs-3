From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: fix bool handling for empty and zero values
Date: Wed, 21 Feb 2018 17:57:14 +0000
Message-ID: <35266.rc169724331@nixpkgs.nixlore.dev>
In-Reply-To: <35266.rc169693570@nixpkgs.nixlore.dev>
References: <35266@nixpkgs.nixlore.dev> <35266.rc169693570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35266#discussion_r169724331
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

Ah, didn't know that!
