From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlpack: init at 3.2.1
Date: Mon, 18 Nov 2019 00:37:11 +0000
Message-ID: <73469.rc347171103@nixpkgs.nixlore.dev>
In-Reply-To: <73469.rc347137675@nixpkgs.nixlore.dev>
References: <73469@nixpkgs.nixlore.dev> <73469.rc347137675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73469#discussion_r347171103
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mlpack/default.nix b/pkgs/development/libraries/mlpack/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "mlpack";
> +    rev = version;
> +    sha256 = "sha256-/UN/Pmt7m3s9pq4I3XTt0AbHEj3nbbdWeLLcs1TE+9w=";
> +  };
> +
> +  buildInputs = [ cmake armadillo boost ensmallen ];
> +
> +  cmakeFlags = [ "-DUSE_OPENMP=${if enableOpenMP then "ON" else "OFF"}" ];

Right
