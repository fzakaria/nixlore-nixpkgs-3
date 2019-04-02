From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Apache Flume Initial Package 1.9.0
Date: Tue, 02 Apr 2019 14:37:05 +0000
Message-ID: <58728.rc271338500@nixpkgs.nixlore.dev>
In-Reply-To: <58728.patch.d6b443fc396c@nixpkgs.nixlore.dev>
References: <58728@nixpkgs.nixlore.dev> <58728.patch.d6b443fc396c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58728#discussion_r271338500
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-flume/default.nix b/pkgs/servers/apache-flume/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  name = "apache-flume-${version}";
> +
> +  src = fetchurl {
> +    url = "mirror://apache/flume/${version}/apache-flume-${version}-bin.tar.gz";
> +    inherit sha256;
> +  };
> +
> +  buildInputs = [ hadoop jre makeWrapper bash gnused coreutils ];

Fixed, thanks! Old habit's die hard (:
