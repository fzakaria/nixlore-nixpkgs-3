From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arduino-mk: init at 1.6.0
Date: Wed, 19 Dec 2018 10:49:26 +0000
Message-ID: <52112.rc242871106@nixpkgs.nixlore.dev>
In-Reply-To: <52112.rc242406466@nixpkgs.nixlore.dev>
References: <52112@nixpkgs.nixlore.dev> <52112.rc242406466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52112#discussion_r242871106
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/arduino-mk/default.nix b/pkgs/development/arduino/arduino-mk/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "sudar";
> +    repo   = "Arduino-Makefile";
> +    rev    = "${version}";
> +    sha256 = "0flpl97d2231gp51n3y4qvf3y1l8xzafi1sgpwc305vwc2h4dl2x";
> +  };
> +
> +  phases = ["installPhase"];

So, I can easily add the symbolic link stuff. But where are we at ONLY using the `fetchFromGithub`? Because the initial reason was, that it does not include metadata.
