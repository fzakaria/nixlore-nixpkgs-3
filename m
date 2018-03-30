From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init cconv at 0.6.3
Date: Fri, 30 Mar 2018 19:30:54 +0000
Message-ID: <37821.rc178358881@nixpkgs.nixlore.dev>
In-Reply-To: <37821.patch.edc878659146@nixpkgs.nixlore.dev>
References: <37821@nixpkgs.nixlore.dev> <37821.patch.edc878659146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37821#discussion_r178358881
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/cconv/default.nix b/pkgs/tools/text/cconv/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  name = "cconv-${version}";
> +  
> +  src = fetchurl {
> +    url = "https://github.com/xiaoyjy/cconv/archive/v${version}.tar.gz";
> +    sha256 = "82f46a94829f5a8157d6f686e302ff5710108931973e133d6e19593061b81d84";
> +  };
> +
> +  buildInputs = [ autoconf automake libtool ];

please use `nativeBuildInputs = [ autoreconfHook ];` instead of this and the `autogen.sh` below.
