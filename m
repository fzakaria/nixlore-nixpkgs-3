From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rdesktop: enable credssp
Date: Wed, 22 Nov 2017 06:48:05 +0000
Message-ID: <31921.rc152480505@nixpkgs.nixlore.dev>
In-Reply-To: <31921.patch.4434843d9cfb@nixpkgs.nixlore.dev>
References: <31921@nixpkgs.nixlore.dev> <31921.patch.4434843d9cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31921#discussion_r152480505
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgssglue/default.nix b/pkgs/development/libraries/libgssglue/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    ${kerberos}/lib/libgssapi_krb5.so mechglue_internal_krb5_init
> +    EOF
> +  '';
> +
> +  meta = with stdenv.lib.maintainers; {
> +    homepage = http://www.citi.umich.edu/projects/nfsv4/linux/;
> +    description = "Exports a gssapi interface which calls other random gssapi libraries";
> +    license = "BSD";

Please use ```stdenv.lib.licenses.bsd3``` here instead of ```"BSD"```.

You may also want to bring in "stdenv.lib" instead of "stdenv.lib.maintainers", so you can access license/platforms/maintainers more succinctly within the meta attrset.
