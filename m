From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Wed, 29 Jan 2020 16:20:08 +0000
Message-ID: <78772.rc372484681@nixpkgs.nixlore.dev>
In-Reply-To: <78772.rc372484460@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.rc372484460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r372484681
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcint/default.nix b/pkgs/development/libraries/libcint/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  cmakeFlags = [
> +    "-DENABLE_TEST=1"
> +    "-DQUICK_TEST=1"
> +    "-DCMAKE_INSTALL_PREFIX=" # ends up double-adding /nix/store/... prefix, this avoids issue
> +  ];
> +
> +  doCheck = true;
> +  checkInputs = [ python pythonPackages.numpy ];

interpreter will be brought in through propagatedBuildInputs
