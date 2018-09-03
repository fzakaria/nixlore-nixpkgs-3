From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Skaware summer 2018 release
Date: Mon, 03 Sep 2018 08:47:22 +0000
Message-ID: <45970.rc214615636@nixpkgs.nixlore.dev>
In-Reply-To: <45970.patch.d8d02a886eca@nixpkgs.nixlore.dev>
References: <45970@nixpkgs.nixlore.dev> <45970.patch.d8d02a886eca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45970#discussion_r214615636
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/skaware/build-skaware-package.nix b/pkgs/build-support/skaware/build-skaware-package.nix
> @@ -0,0 +1,128 @@
> [...]
> +    if [[ "$rem" != "" ]]; then
> +      echo "ERROR: These files should be either moved or deleted:"
> +      cat $TMP/remaining-files | xargs -0 ${file}/bin/file
> +      exit 1
> +    fi
> +  '';
> +
> +  meta = {

The disadvantage of having `meta` here though is that `nix edit` breaks: https://github.com/NixOS/nixpkgs/pull/45948
