From: "jpivarski" <jpivarski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.uproot: init at 2.8.23.
Date: Fri, 20 Apr 2018 21:09:34 +0000
Message-ID: <39120.rc183170207@nixpkgs.nixlore.dev>
In-Reply-To: <39120.rc183009329@nixpkgs.nixlore.dev>
References: <39120@nixpkgs.nixlore.dev> <39120.rc183009329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39120#discussion_r183170207
X-GitHub-Login: jpivarski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uproot/default.nix b/pkgs/development/python-modules/uproot/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "scikit-hep";
> +    repo   = "uproot";
> +    rev    = "${version}";
> +    sha256 = "07f6h7zcvjc4ynqydp12cbq8c6bb8964s1i65cc25py4mg46f4my";
> +  };
> +
> +  # Why does it propagate packages that are used for testing?

You can't do anything sensible in uproot without Numpy. It's an absolute requirement. I hope the setup.py reflects that.

Many of the other libraries that uproot might use are optional, particularly compression codecs that aren't found in all ROOT files.
