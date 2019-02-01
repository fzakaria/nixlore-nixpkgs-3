From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcj: fix build on Darwin
Date: Fri, 01 Feb 2019 10:04:52 +0000
Message-ID: <54578.rc252994055@nixpkgs.nixlore.dev>
In-Reply-To: <54578.rc252821912@nixpkgs.nixlore.dev>
References: <54578@nixpkgs.nixlore.dev> <54578.rc252821912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54578#discussion_r252994055
X-GitHub-Login: alyssais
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

My research at the time suggested that checking the output of install_name_tool was by far the simplest way to do it. I don’t think this would really ignore any other problems, since it’s quite specific.
