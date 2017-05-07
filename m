From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.piexif: init at 1.0.12
Date: Sun, 07 May 2017 06:23:26 +0000
Message-ID: <25563.rc115135075@nixpkgs.nixlore.dev>
In-Reply-To: <25563.patch.976d811ad4ba@nixpkgs.nixlore.dev>
References: <25563@nixpkgs.nixlore.dev> <25563.patch.976d811ad4ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25563#discussion_r115135075
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/piexif/default.nix b/pkgs/development/python-modules/piexif/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  # pillow needed for unit tests
> +  buildInputs = [ pillow ];
> +
> +  # No .tar.gz source available at PyPI, only .zip source, so need to use
> +  # fetchurl because fetchPypi doesn't support .zip.
> +  src = fetchurl {
> +    url = "mirror://pypi/packages/source/p/${pname}/${name}.zip";

this url repeats a portion and thus downloading the file fails. The following would work:
```
"mirror://pypi/${builtins.substring 0 1 pname}/${pname}/${name}.zip";
```
