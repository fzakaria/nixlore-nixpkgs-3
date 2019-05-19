From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgloader: re-init at 3.6.1
Date: Sun, 19 May 2019 10:38:20 +0000
Message-ID: <61702.rc285374059@nixpkgs.nixlore.dev>
In-Reply-To: <61702.patch.c2bde0102b1d@nixpkgs.nixlore.dev>
References: <61702@nixpkgs.nixlore.dev> <61702.patch.c2bde0102b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61702#discussion_r285374059
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pgloader/default.nix b/pkgs/development/tools/pgloader/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "https://github.com/dimitri/pgloader/releases/download/v3.6.1/pgloader-bundle-3.6.1.tgz";
> +    sha256 = "1sm8xmq30d1biin5br0y3vrv4fydbrzfqglz1hnvrkdyxrg7d6f9";
> +  };
> +
> +  buildInputs = [ sbcl cacert sqlite freetds libzip curl git openssl makeWrapper ];

Aren't `git` and `makeWrapper` native build inputs?
