From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rdesktop: enable credssp
Date: Wed, 22 Nov 2017 16:35:03 +0000
Message-ID: <31921.rc152617798@nixpkgs.nixlore.dev>
In-Reply-To: <31921.rc152480505@nixpkgs.nixlore.dev>
References: <31921@nixpkgs.nixlore.dev> <31921.rc152480505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31921#discussion_r152617798
X-GitHub-Login: corngood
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

Fixed.  I think this is probably the cleanest way to do it.
