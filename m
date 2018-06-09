From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixcw : init at 3.5.1
Date: Sat, 09 Jun 2018 15:39:16 +0000
Message-ID: <41747.rc194231303@nixpkgs.nixlore.dev>
In-Reply-To: <41747.patch.d2ea91a3db1d@nixpkgs.nixlore.dev>
References: <41747@nixpkgs.nixlore.dev> <41747.patch.d2ea91a3db1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41747#discussion_r194231303
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/unixcw/default.nix b/pkgs/applications/misc/unixcw/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  name = "unixcw-${version}";
> +  version = "3.5.1";
> +  src = fetchurl {
> +    url = mirror://sourceforge/unixcw/unixcw_3.5.1.orig.tar.gz;
> +    sha256 ="5f3aacd8a26e16e6eff437c7ae1e9b389956fb137eeb3de24670ce05de479e7a";
> +  };
> +  patches = [
> +    ./remove-use-of-dlopen.patch.gz

gzipping this patch seems excessive to me; how about we just have the .patch file unzipped.
