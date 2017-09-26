From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bcolz init at 1.1.2
Date: Tue, 26 Sep 2017 07:31:11 +0000
Message-ID: <29627.rc140976156@nixpkgs.nixlore.dev>
In-Reply-To: <29627.patch.ebb565600161@nixpkgs.nixlore.dev>
References: <29627@nixpkgs.nixlore.dev> <29627.patch.ebb565600161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29627#discussion_r140976156
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bcolz/default.nix b/pkgs/development/python-modules/bcolz/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +    src = fetchPypi {
> +      inherit pname version;
> +      sha256 = "0ws0b9p1r4gcxic7fm8clm2q2ily3bd6i4giczw4s6gv5ilk7ds2";
> +    };
> +
> +    doCheck = isPy27;
> +    propagatedBuildInputs = [ numpy mock setuptools_scm ];

is setuptools_scm needed during runtime?
