From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sslyze: init at 3.0.7
Date: Wed, 27 May 2020 17:07:33 +0000
Message-ID: <89034.rc431305005@nixpkgs.nixlore.dev>
In-Reply-To: <89034.patch.9ec1297d8a54@nixpkgs.nixlore.dev>
References: <89034@nixpkgs.nixlore.dev> <89034.patch.9ec1297d8a54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89034#discussion_r431305005
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sslyze/default.nix b/pkgs/development/python-modules/sslyze/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    version = cryptographyVersion;
> +    src = fetchPypi {
> +      inherit version;
> +      pname = o.pname;
> +      sha256 = "0vlqy2pki0fh1h6l6cbb43z3g2n9fv0849dzb5gqwjv0bkpx7b0c";
> +    };
> +  });
> +in

unfortunately this isn't allowed in `python-modules` as it can create an incoherent python package set when paired with other python packages. Please try first to relax the version bounds.
