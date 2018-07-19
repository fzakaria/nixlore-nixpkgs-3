From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circleci: init at 0.0.4705-deba4df
Date: Thu, 19 Jul 2018 19:13:49 +0000
Message-ID: <43608.rc203840836@nixpkgs.nixlore.dev>
In-Reply-To: <43608.patch.c9dbefca5935@nixpkgs.nixlore.dev>
References: <43608@nixpkgs.nixlore.dev> <43608.patch.c9dbefca5935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43608#discussion_r203840836
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/circleci/default.nix b/pkgs/applications/misc/circleci/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "0.0.4705-deba4df";
> +
> +  src = fetchurl {
> +    url = "https://github.com/circleci/local-cli/archive/v${version}.tar.gz";
> +    sha256 = "0an0d4n87zv379lbapk4aa5x83nmfwgqf1w5vgvnlkmza49xij2q";
> +  };
> +
> +  buildInputs = [ bash ];

Why do you need bash as a build input? It seems you only copy files.
