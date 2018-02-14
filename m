From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeModulesClosure: support firmware
Date: Wed, 14 Feb 2018 01:07:24 +0000
Message-ID: <34928.rc168052705@nixpkgs.nixlore.dev>
In-Reply-To: <34928.patch.8c8dd964ad57@nixpkgs.nixlore.dev>
References: <34928@nixpkgs.nixlore.dev> <34928.patch.8c8dd964ad57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34928#discussion_r168052705
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
> @@ -33,4 +33,13 @@ for module in $closure; do
>      echo $target >> $out/insmod-list
>  done
>  
> +mkdir -p $out/lib/firmware
> +for module in $closure; do
> +    for i in $(modinfo -F firmware $module); do
> +        mkdir -p "$out/lib/firmware/$(dirname "$i")"
> +        echo "firmware: $i"

Maybe print the name of the module that needs the firmware as well?

LGTM otherwise.
