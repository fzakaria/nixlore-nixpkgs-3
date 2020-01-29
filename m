From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Wed, 29 Jan 2020 19:33:53 +0000
Message-ID: <78772.rc372587996@nixpkgs.nixlore.dev>
In-Reply-To: <78772.rc372501418@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.rc372501418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r372587996
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-aqua/default.nix b/pkgs/development/python-modules/qiskit-aqua/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    pytorch # Optional extra
> +    qiskit-terra
> +    qiskit-ignis
> +    quandl
> +    scikitlearn
> +  ];
> +
> +  # Tests take about 12 mins to run on 8-core, parallelized. Not sure if worth running or not.

stestr theoretically runs them multi-threaded, unless nix does some behind-the-scenes magic to make that not happen.
