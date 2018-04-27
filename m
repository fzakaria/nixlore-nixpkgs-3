From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Implement standardized "use flags" for Nixpkgs
Date: Fri, 27 Apr 2018 19:47:07 +0000
Message-ID: <39580.rc184789499@nixpkgs.nixlore.dev>
In-Reply-To: <39580.rc184717888@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev> <39580.rc184717888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580#discussion_r184789499
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/options.nix b/pkgs/top-level/options.nix
> @@ -0,0 +1,128 @@
> +{lib, stdenv}:

Yeah definitely! targetPlatform might actually make more sense though. In fact, one of the big reasons for doing this is getting rid of a lot of the ```stdenv.isDarwin``` and ```stdenv.isLinux``` that is spread accross Nixpkgs. Quite a few should be easily replaced with ```withApple```, ```withSystemd``` and ```withAlsa```.
