From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libvmi: init at 0.12
Date: Wed, 04 Jul 2018 08:11:51 +0000
Message-ID: <42683.rc200042221@nixpkgs.nixlore.dev>
In-Reply-To: <42683.rc199992027@nixpkgs.nixlore.dev>
References: <42683@nixpkgs.nixlore.dev> <42683.rc199992027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42683#discussion_r200042221
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvmi/default.nix b/pkgs/development/libraries/libvmi/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "libvmi";
> +    repo = "libvmi";
> +    rev = "v${version}";
> +    sha256 = "0wbi2nasb1gbci6cq23g6kq7i10rwi1y7r44rl03icr5prqjpdyv";
> +  };
> +
> +  buildInputs = [ glib which libvirt json_c ] ++ (optional xenSupport xen);
> +  nativeBuildInputs = [ autoreconfHook yacc bison flex libtool autoconf automake pkgconfig ];

Yes, you're right. I didn't question the inputs from @proteansec. Only one of either `yacc` or `bison` is required. I'll remove `yacc`.
