From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Wed, 17 Jul 2019 10:16:47 +0000
Message-ID: <61438.rc304325180@nixpkgs.nixlore.dev>
In-Reply-To: <61438.patch.53a4c3511bd7@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.patch.53a4c3511bd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r304325180
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/thrift/0.10.nix b/pkgs/development/libraries/thrift/0.10.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  # Workaround to make the python wrapper not drop this package:
> +  # pythonFull.buildEnv.override { extraLibs = [ thrift ]; }
> +  pythonPath = [];
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [
> +    boost zlib libevent openssl python bison flex twisted

Are `bison` and `flex` actually used after building the application? My guess is they belong in `nativeBuildInputs`.
