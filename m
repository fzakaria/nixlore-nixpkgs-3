From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: Fail loudly when misused
Date: Mon, 24 Apr 2017 14:52:26 +0000
Message-ID: <24944.rc112967547@nixpkgs.nixlore.dev>
In-Reply-To: <24944.rc112960827@nixpkgs.nixlore.dev>
References: <24944@nixpkgs.nixlore.dev> <24944.rc112960827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24944#discussion_r112967547
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh
> @@ -36,9 +36,12 @@ wrapGAppsHook() {
>    done
>  
>    if [ -z "$dontWrapGApps" ]; then
> -    for i in $prefix/bin/* $prefix/libexec/*; do
> -      echo "Wrapping app $i"
> -      wrapProgram "$i" "${gappsWrapperArgs[@]}"
> +    # Loop over files, without falling prey to filenames containing

Well, then maybe the comment is misleading since it suggests the change is intended to fix handling of file names that contain white space? Am I missing something?
