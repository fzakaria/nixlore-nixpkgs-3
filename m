From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adafruit-ampy: init at 1.0.7
Date: Wed, 15 May 2019 06:27:22 +0000
Message-ID: <61495.rc284102504@nixpkgs.nixlore.dev>
In-Reply-To: <61495.patch.e5b4f6f4ed46@nixpkgs.nixlore.dev>
References: <61495@nixpkgs.nixlore.dev> <61495.patch.e5b4f6f4ed46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61495#discussion_r284102504
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/adafruit-ampy/default.nix b/pkgs/tools/misc/adafruit-ampy/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "1.0.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1dz5sksalccv4c3bzk3c1jxpg3s28lwlw8hfwc9dfxhw3a1np3fd";
> +  };
> +
> +  propagatedBuildInputs = [ click python-dotenv pyserial setuptools_scm ];

setuptools_scm is typically only a build-time dependency, `nativeBuildInput`.
