From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mkl-service: init at 2.1.0
Date: Tue, 16 Jul 2019 18:13:40 +0000
Message-ID: <64932.rc304050874@nixpkgs.nixlore.dev>
In-Reply-To: <64932.patch.08d10e04dbaa@nixpkgs.nixlore.dev>
References: <64932@nixpkgs.nixlore.dev> <64932.patch.08d10e04dbaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64932#discussion_r304050874
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkl-service/default.nix b/pkgs/development/python-modules/mkl-service/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1bnpgx629rxqf0yhn0jn68ypj3dqv6njc3981j1g8j8rsm5lycrn";
> +  };
> +
> +  MKLROOT = mkl;
> +
> +  checkInputs = [ nose ];
> +  propagatedBuildInputs = [ cython mkl six ];

Is cython needed during runtime...?
