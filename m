From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgloader: re-init at 3.6.1
Date: Sun, 19 May 2019 10:45:17 +0000
Message-ID: <61702.rc285374264@nixpkgs.nixlore.dev>
In-Reply-To: <61702.rc285374059@nixpkgs.nixlore.dev>
References: <61702@nixpkgs.nixlore.dev> <61702.rc285374059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61702#discussion_r285374264
X-GitHub-Login: mguentner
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

Good point. Force pushed.
