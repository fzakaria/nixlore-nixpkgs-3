From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flask-restplus: update to 0.10
Date: Fri, 23 Jun 2017 17:08:31 +0000
Message-ID: <26714.rc123799025@nixpkgs.nixlore.dev>
In-Reply-To: <26714.rc123424085@nixpkgs.nixlore.dev>
References: <26714@nixpkgs.nixlore.dev> <26714.rc123424085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26714#discussion_r123799025
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-restplus/default.nix b/pkgs/development/python-modules/flask-restplus/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1qs9c3fzidd0m3r8rhw0zqrlsaqr2561z45xs6kg19l7c2x6g5qj";
> +  };
> +
> +  checkInputs = [ nose blinker tzlocal mock rednose ];
> +  propagatedBuildInputs = [ flask six jsonschema pytz aniso8601 flask-restful ];

Wait, I don't think I did. You may be referring to `flask-restful`? These are different projects:
 * https://github.com/flask-restful/flask-restful
 * https://github.com/noirbizarre/flask-restplus
