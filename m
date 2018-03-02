From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infiniband-diags: init at 2.0.0
Date: Fri, 02 Mar 2018 02:51:38 +0000
Message-ID: <36152.rc171754254@nixpkgs.nixlore.dev>
In-Reply-To: <36152.rc171459720@nixpkgs.nixlore.dev>
References: <36152@nixpkgs.nixlore.dev> <36152.rc171459720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36152#discussion_r171754254
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/infiniband-diags/default.nix b/pkgs/tools/networking/infiniband-diags/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  buildInputs = [ rdma-core glib opensm ];
> +
> +  preConfigure = ''
> +    export CFLAGS="-I${opensm}/include/infiniband"
> +    ./autogen.sh
> +  '';
> +

Thanks. FWIW, the approach in [perl-modules](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/perl-modules/generic/builder.sh) seems a little nicer, but it should ideally be factored out into a separate function like wrapProgram or patchShebangs. (Though I'm not sure how often it would be useful outside of actual perl packages...)
