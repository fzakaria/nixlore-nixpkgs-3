From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arduino-mk: init at 1.6.0
Date: Tue, 18 Dec 2018 04:55:32 +0000
Message-ID: <52112.rc242406466@nixpkgs.nixlore.dev>
In-Reply-To: <52112.patch.31c3d157aeb5@nixpkgs.nixlore.dev>
References: <52112@nixpkgs.nixlore.dev> <52112.patch.31c3d157aeb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52112#discussion_r242406466
X-GitHub-Login: matthewbauer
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

It is not recommended to set phases directly. I would recommend just putting everything in fetchfromGitHub;

```
fetchFromGitHub rec {
  version = "1.6.0";
	name = "arduino-mk-${version}";
	owner  = "sudar";
	repo   = "Arduino-Makefile";
	rev    = "${version}";
	sha256 = "0flpl97d2231gp51n3y4qvf3y1l8xzafi1sgpwc305vwc2h4dl2x";
}
```

This avoids the need to copy.
