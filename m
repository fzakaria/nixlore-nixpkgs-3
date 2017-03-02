From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docopt.cpp: init at 0.6.2
Date: Thu, 02 Mar 2017 21:51:49 +0000
Message-ID: <23400.rc104039008@nixpkgs.nixlore.dev>
In-Reply-To: <23400.patch.ed7a1ac30273@nixpkgs.nixlore.dev>
References: <23400@nixpkgs.nixlore.dev> <23400.patch.ed7a1ac30273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23400#discussion_r104039008
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/docopt_cpp/default.nix b/pkgs/development/libraries/docopt_cpp/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  cmakeFlags = ["-DWITH_TESTS=ON"];
> +
> +  doCheck = true;
> +
> +  checkPhase = "python ./run_tests";
> +
> +  meta = with stdenv.lib; {

no need of writing stdenv.lib in license and platforms when you do meta = with stdenv.lib
