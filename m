From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cygwin fixes
Date: Tue, 23 May 2017 13:49:53 +0000
Message-ID: <26021.rc117996239@nixpkgs.nixlore.dev>
In-Reply-To: <26021.patch.dd8d0e300064@nixpkgs.nixlore.dev>
References: <26021@nixpkgs.nixlore.dev> <26021.patch.dd8d0e300064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26021#discussion_r117996239
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/win-dll-link.sh b/pkgs/build-support/setup-hooks/win-dll-link.sh
> @@ -35,7 +35,7 @@ _linkDLLs() {
>          local dllPath2
>          for dllPath2 in "$dllPath" "$(dirname $(readlink "$dllPath" || echo "$dllPath"))"/*.dll; do
>              if [ -e ./"$(basename "$dllPath2")" ]; then continue; fi
> -            ln -sr "$dllPath2" .
> +            CYGWIN+=\ winsymlinks:nativestrict ln -sr "$dllPath2" .

This forces cygwin to use real symlinks, which are needed for the windows library loader.  Unfortunately it depends on having elevated permissions in some cases.
