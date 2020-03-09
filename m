From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] appimage-run: unify appimageTools and appimage-run
Date: Mon, 09 Mar 2020 11:58:00 +0000
Message-ID: <81833.rc389615194@nixpkgs.nixlore.dev>
In-Reply-To: <81833.rc389595136@nixpkgs.nixlore.dev>
References: <81833@nixpkgs.nixlore.dev> <81833.rc389595136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81833#discussion_r389615194
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/appimage-exec.sh b/pkgs/build-support/appimage/appimage-exec.sh
> @@ -0,0 +1,142 @@
> [...]
> +  if [[ "$appimageSignature" != "AI" ]]; then
> +    echo "Not an appimage."
> +    exit
> +  fi
> +
> +  case "$appimageType" in
> +    1 ) echo "Uncompress $(basename "$src") of type $appimageType."
> +        mkdir "$out"

i could not do that for unsquashfs, so i prefer not. the latest directory should not exist, that's a limitation of unsquashfs -d .
