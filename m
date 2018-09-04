From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Skaware summer 2018 release
Date: Tue, 04 Sep 2018 21:01:20 +0000
Message-ID: <45970.rc215065712@nixpkgs.nixlore.dev>
In-Reply-To: <45970.rc214615636@nixpkgs.nixlore.dev>
References: <45970@nixpkgs.nixlore.dev> <45970.rc214615636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45970#discussion_r215065712
X-GitHub-Login: Profpatsch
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

Hm, after trying it out it looks like I need to have the meta attribute in the package calling the function. I’m not in favor of duplication to support hacks like this. :(
