From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: init at 15.6
Date: Sat, 21 Jul 2018 19:39:33 +0000
Message-ID: <43680.rc204219719@nixpkgs.nixlore.dev>
In-Reply-To: <43680.patch.e97256adbf4d@nixpkgs.nixlore.dev>
References: <43680@nixpkgs.nixlore.dev> <43680.patch.e97256adbf4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43680#discussion_r204219719
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/msbuild/default.nix b/pkgs/development/tools/build-managers/msbuild/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "15.6";
> +
> +  src = fetchurl {
> +    url = "https://download.mono-project.com/repo/ubuntu/pool/main/m/msbuild/msbuild_15.6+xamarinxplat.2018.01.17.14.14-0xamarin2+ubuntu1404b1_all.deb";
> +    sha256 = "0jgw80p9dr9mi40i8vy22y3b5d4byr26s9gvs5xjjgdzqdrlj9fm";
> +  };
> +
> +  buildInputs = [ dpkg ];

This Should go in nativeBuildInputs.
