From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pygrok: init at 1.0.0
Date: Sun, 08 Dec 2019 00:32:02 +0000
Message-ID: <75105.rc355151831@nixpkgs.nixlore.dev>
In-Reply-To: <75105.patch.1a69851bcb8e@nixpkgs.nixlore.dev>
References: <75105@nixpkgs.nixlore.dev> <75105.patch.1a69851bcb8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75105#discussion_r355151831
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygrok/default.nix b/pkgs/development/python-modules/pygrok/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1bqhb1pyd2c9rgbc4pjhf673x23hmcdsx1lxximbgsm01cy5wqxf";
> +  };
> +
> +  propagatedBuildInputs = [ regex ];
> +

please add tests, they are important to make sure you aren't broken by dependency bumps. May need to checkout from github

```
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
Finished executing setuptoolsCheckPhase
/nix/store/bjqg9szrr90xip7g88habsc1vi2i08lz-python3.7-pygrok-1.0.0
```
