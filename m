From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylibftdi: init at 0.18.1
Date: Fri, 18 Oct 2019 17:33:15 +0000
Message-ID: <71286.rc336599012@nixpkgs.nixlore.dev>
In-Reply-To: <71286.rc336564604@nixpkgs.nixlore.dev>
References: <71286@nixpkgs.nixlore.dev> <71286.rc336564604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71286#discussion_r336599012
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibftdi/default.nix b/pkgs/development/python-modules/pylibftdi/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    httpserver
> +    libftdi1
> +    pkgs.libusb1
> +  ];
> +
> +  doCheck = false;

tests are really important to verify the package is still valid. We have the ability to largely disregard version bounds, and tests are kind of our saving grace.
