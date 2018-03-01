From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infiniband-diags: init at 2.0.0
Date: Thu, 01 Mar 2018 04:18:30 +0000
Message-ID: <36152.rc171459720@nixpkgs.nixlore.dev>
In-Reply-To: <36152.patch.6dfe15185255@nixpkgs.nixlore.dev>
References: <36152@nixpkgs.nixlore.dev> <36152.patch.6dfe15185255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36152#discussion_r171459720
X-GitHub-Login: markuskowa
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

I would recommend adding the following code. When I tried to package it the perl based executables failed to start
without setting `PERL5LIB`.

```
  postInstall = ''
    rm -r $out/var
  '';

  postFixup = ''
    for pls in `find $out/bin -name "*.pl"`; do
      echo "wrapping $pls"
      wrapProgram $pls --prefix PERL5LIB : "$out/lib/perl5/site_perl"
    done
  '';

```
