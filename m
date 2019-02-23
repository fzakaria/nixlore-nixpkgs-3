From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kde-applications: 18.12.1 -> 18.12.3
Date: Sat, 23 Feb 2019 18:00:00 +0000
Message-ID: <56155.rc259587241@nixpkgs.nixlore.dev>
In-Reply-To: <56155.patch.8be962f65970@nixpkgs.nixlore.dev>
References: <56155@nixpkgs.nixlore.dev> <56155.patch.8be962f65970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56155#discussion_r259587241
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/fetch-kde-qt.sh b/maintainers/scripts/fetch-kde-qt.sh
> @@ -38,8 +39,8 @@ gawk -F , "{ print \$1 }" $csv | sort | uniq | while read name; do
>      latestVersion=$(echo "$versions" | sort -rV | head -n 1)
>      src=$(gawk -F , "/^$name,$latestVersion,/ { print \$3 }" $csv)
>      filename=$(gawk -F , "/^$name,$latestVersion,/ { print \$4 }" $csv)
> -    url="${src:2}"
> -    sha256=$(nix-hash --type sha256 --base32 --flat "$src")
> +    url="$(dirname "${src:2}")/$filename"

Maybe `$filename` is not safe here as the original name is modified
