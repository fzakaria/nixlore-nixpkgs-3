From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: Fail loudly when misused
Date: Sun, 16 Apr 2017 07:27:25 +0000
Message-ID: <24944.rc111679713@nixpkgs.nixlore.dev>
In-Reply-To: <24944.rc111679647@nixpkgs.nixlore.dev>
References: <24944@nixpkgs.nixlore.dev> <24944.rc111679647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24944#discussion_r111679713
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh
> @@ -36,9 +36,12 @@ wrapGAppsHook() {
> [...]
>    if [ -z "$dontWrapGApps" ]; then
> -    for i in $prefix/bin/* $prefix/libexec/*; do
> -      echo "Wrapping app $i"
> -      wrapProgram "$i" "${gappsWrapperArgs[@]}"
> +    # Loop over files, without falling prey to filenames containing
> +    # newlines, backslashes, or other horrible things.
> +    find "${prefix}/bin" "${prefix}/libexec" -type f -executable -print0 \
> +    | while IFS= read -r -d '' file; do

Ok. Probably works. I was just reading this [FAQ](http://mywiki.wooledge.org/BashFAQ/020), where variables were set in the loop, which is not the case here.
