From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.markdownsuperscript: init at 2.0.0
Date: Sat, 01 Jul 2017 17:10:43 +0000
Message-ID: <26985.rc125165549@nixpkgs.nixlore.dev>
In-Reply-To: <26985.rc125078009@nixpkgs.nixlore.dev>
References: <26985@nixpkgs.nixlore.dev> <26985.rc125078009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26985#discussion_r125165549
X-GitHub-Login: Zimmi48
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

@FRidh OK thanks. I suppose I should change the comment on the `doCheck = false;` then. What do you think of:

```
doCheck = false; # Did not manage to get the tests to work, see PR #26985 for details on the failed attempt.
```
