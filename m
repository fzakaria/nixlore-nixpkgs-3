From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litmus: init at 0.13
Date: Thu, 05 Sep 2019 08:21:21 +0000
Message-ID: <68118.rc321131433@nixpkgs.nixlore.dev>
In-Reply-To: <68118.rc320933132@nixpkgs.nixlore.dev>
References: <68118@nixpkgs.nixlore.dev> <68118.rc320933132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68118#discussion_r321131433
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/litmus/default.nix b/pkgs/tools/networking/litmus/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchurl {
> +    url = "http://webdav.org/neon/litmus/${name}.tar.gz";
> +    sha256 = "09d615958121706444db67e09c40df5f753ccf1fa14846fdeb439298aa9ac3ff";
> +  };
> +
> +  buildInputs = [ openssl ];
> +  configureFlags = [ "--with-ssl" ];
> +  installFlags = [ "PREFIX=$(out)" ];

Yes, installFlags may be dropped, I think.
