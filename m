From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.oauthenticator & dependencies
Date: Sat, 03 Feb 2018 10:11:22 +0000
Message-ID: <34079.rc165810790@nixpkgs.nixlore.dev>
In-Reply-To: <34079.patch.e4718a81bf8b@nixpkgs.nixlore.dev>
References: <34079@nixpkgs.nixlore.dev> <34079.patch.e4718a81bf8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34079#discussion_r165810790
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oauthenticator/default.nix b/pkgs/development/python-modules/oauthenticator/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "oauthenticator";
> +  version = "0.7.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0rlg63ii7sxj1xad2nx6wk1xgv3a8dm0az0q9g2v6hdv9cnc4b55";
> +  };
> +

```nix
  checkPhase = ''
    py.test oauthenticator/tests
  '';

  # No tests in archive
  doCheck = false;
```
The tests folder does exist on GitHub.
