From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update scripts for tp_smapi & thunderbird-bin
Date: Fri, 16 Dec 2016 17:28:23 +0000
Message-ID: <21208.rc92851844@nixpkgs.nixlore.dev>
In-Reply-To: <21208.rc92850713@nixpkgs.nixlore.dev>
References: <21208@nixpkgs.nixlore.dev> <21208.rc92850713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21208#discussion_r92851844
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tp_smapi/update.nix b/pkgs/os-specific/linux/tp_smapi/update.nix
> @@ -0,0 +1,23 @@
> [...]
> +latest_tag=`echo $tags | jq -r '.[] | .name' | grep -oP "^tp-smapi/\K.*" | sort --version-sort | tail -1`
> +sha256=`curl -sL "https://github.com/evgeni/tp_smapi/archive/tp-smapi/$latest_tag.tar.gz" | sha256sum | cut -d" " -f1`
> +
> +cat > update.json <<EOF
> +{
> +  "version": "$latest_tag",
> +  "url": "https://github.com/evgeni/tp_smapi/archive/tp-smapi/$latest_tag.tar.gz",
> +  "sha256": "$sha256"

@Mic92 for me more important then correctness in this scripts is that everybody can understand them and fix them. this scripts whether they are written in haskell or in bash will brake not because of the language choice but because upstream will change.

for tools to manipulate json i usually use ``jq`` and for tools needing some html parsing i use ``xidel`` and glue things together with bash.
