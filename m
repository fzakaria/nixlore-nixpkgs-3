From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.piexif: init at 1.0.12
Date: Mon, 15 May 2017 06:48:02 +0000
Message-ID: <25563.rc116419913@nixpkgs.nixlore.dev>
In-Reply-To: <25563.patch.976d811ad4ba@nixpkgs.nixlore.dev>
References: <25563@nixpkgs.nixlore.dev> <25563.patch.976d811ad4ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25563#discussion_r116419913
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/piexif/default.nix b/pkgs/development/python-modules/piexif/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";
> +  pname = "piexif";
> +  version = "1.0.12";
> +
> +  # pillow needed for unit tests
> +  buildInputs = [ pillow ];

While not used much yet, `checkInputs` is meant for tests.
