From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcj: fix build on Darwin
Date: Thu, 31 Jan 2019 20:09:29 +0000
Message-ID: <54578.rc252821912@nixpkgs.nixlore.dev>
In-Reply-To: <54578.patch.b9b83748f32b@nixpkgs.nixlore.dev>
References: <54578@nixpkgs.nixlore.dev> <54578.patch.b9b83748f32b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54578#discussion_r252821912
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh b/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh
> @@ -23,7 +23,14 @@ fixDarwinDylibNames() {
>      for fn in "$@"; do
>          if [ -L "$fn" ]; then continue; fi
>          echo "$fn: fixing dylib"
> -        install_name_tool -id "$fn" "${flags[@]}" "$fn"
> +        int_out=$(install_name_tool -id "$fn" "${flags[@]}" "$fn" 2>&1)
> +        result=$?
> +        if [ "$result" -ne 0 ] &&
> +            ! grep "shared library stub file and can't be changed" <<< "$out"

Is there a way to filter out these cases instead of ignoring potential other problems?
