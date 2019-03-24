From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dnslib: init at 0.9.9
Date: Sun, 24 Mar 2019 10:39:06 +0000
Message-ID: <57101.rc268427618@nixpkgs.nixlore.dev>
In-Reply-To: <57101.rc268390975@nixpkgs.nixlore.dev>
References: <57101@nixpkgs.nixlore.dev> <57101.rc268390975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57101#discussion_r268427618
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnslib/default.nix b/pkgs/development/python-modules/dnslib/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0r7q7rgm9dymg7ka4cypzar83c5sagdrfda3fcy5xj0dd7j9kn4q";
> +  };
> +
> +  # Tests are broken on Python 3.7.
> +  doCheck = false;

The package has a non-standard way to run tests and it just turns out that the default checkPhase broke on py3. I fixed it properly now!
