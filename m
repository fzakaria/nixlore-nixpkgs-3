From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmpi: 3.1.3 -> 4.0.0
Date: Wed, 20 Feb 2019 12:14:01 +0000
Message-ID: <54877.rc258454193@nixpkgs.nixlore.dev>
In-Reply-To: <54877.rc258210820@nixpkgs.nixlore.dev>
References: <54877@nixpkgs.nixlore.dev> <54877.rc258210820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54877#discussion_r258454193
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/scalapack/default.nix b/pkgs/development/libraries/science/math/scalapack/default.nix
> @@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
>      sha256 = "0p1r61ss1fq0bs8ynnx7xq4wwsdvs32ljvwjnx6yxr8gd6pawx0c";
>    };
>  
> +  patches = [ ./openmpi4.patch ];

Maybe to clarify on that question: according to repology there is only linuxbrew which has openmpi-4 and scalapack packaged but I do not see a solution to the problem there. We are probably the first distro to package both and have the problem solved.
