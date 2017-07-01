From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.markdownsuperscript: init at 2.0.0
Date: Sat, 01 Jul 2017 17:04:53 +0000
Message-ID: <26985.rc125165468@nixpkgs.nixlore.dev>
In-Reply-To: <26985.rc125078009@nixpkgs.nixlore.dev>
References: <26985@nixpkgs.nixlore.dev> <26985.rc125078009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26985#discussion_r125165468
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdownsuperscript/default.nix b/pkgs/development/python-modules/markdownsuperscript/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1dsx21h9hkx098d5azpw81dcz23rrgzrwlymwv7jri348q26p748";
> +  };
> +
> +  propagatedBuildInputs = [ markdown ];
> +
> +  doCheck = false; # Tests depend on packages which are not available yet in nixpkgs

@Zimmi48 sometimes getting the tests to work takes a lot of time and sometimes they just don't work at all. I appreciate the time you put in it, but if you notice it isn't working or going forward, then we simply merge what we have and leave it at that.
