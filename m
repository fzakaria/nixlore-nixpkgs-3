From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libpsm2: init at 11.2.156
Date: Tue, 28 Apr 2020 08:54:52 +0000
Message-ID: <85920.rc416445598@nixpkgs.nixlore.dev>
In-Reply-To: <85920.patch.e243bdfb9cd0@nixpkgs.nixlore.dev>
References: <85920@nixpkgs.nixlore.dev> <85920.patch.e243bdfb9cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85920#discussion_r416445598
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libpsm2/default.nix b/pkgs/os-specific/linux/libpsm2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    mv $out/usr/* $out
> +    rmdir $out/usr
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/intel/opa-psm2;
> +    description = "The PSM2 library supports a number of fabric media and stacks";
> +    license = stdenv.lib.licenses.gpl2;

COPYING says: "You may choose to be licensed under the terms of the BSD license or the GNU General Public License (GPL) Version 2".
```suggestion
    license = with licenses; [ gpl2 bsd3 ];
```
