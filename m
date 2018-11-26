From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: init at 4.0.0
Date: Mon, 26 Nov 2018 12:00:09 +0000
Message-ID: <51027.rc236226264@nixpkgs.nixlore.dev>
In-Reply-To: <51027.patch.2b87ed7c3297@nixpkgs.nixlore.dev>
References: <51027@nixpkgs.nixlore.dev> <51027.patch.2b87ed7c3297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51027#discussion_r236226264
X-GitHub-Login: Ma27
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

Admittedly I'm not sure if that's a good idea. Python seems to be used often for such cases today and a full rebuild takes a certain amount of power and time and using Python is also one of the advertised ways of using `opencv4` according the documentation.

Also, how is this supposed to be used? I'd love to see it possible to simply add `opencv` to a python environment to start hacking (but there's no build product in `lib/pythonX.X`).
