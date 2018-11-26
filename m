From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: init at 4.0.0
Date: Mon, 26 Nov 2018 12:57:43 +0000
Message-ID: <51027.rc236243161@nixpkgs.nixlore.dev>
In-Reply-To: <51027.rc236226264@nixpkgs.nixlore.dev>
References: <51027@nixpkgs.nixlore.dev> <51027.rc236226264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51027#discussion_r236243161
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -0,0 +1,287 @@
> [...]
> +, enableOpenblas  ? true, openblas
> +, enableContrib   ? true
> +
> +, enableCuda      ? (config.cudaSupport or false), cudatoolkit
> +
> +, enableUnfree    ? false
> +, enableIpp       ? false
> +, enablePython    ? false, pythonPackages

@Ma27 thanks for reminding me to also have Python support. I forced-pushed a [`opencv4`](https://github.com/NixOS/nixpkgs/pull/51027/files#diff-2afbba83e1b14f9e0c304c769831a0e2R1294) attribute in `python-packages.nix`. Note that `4.0.0.nix` is a copy of `3.0.0.nix` so the way we handle Python is the same as with `opencv3`.
