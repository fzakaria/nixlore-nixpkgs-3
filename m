From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: init easywatch and staticjinja
Date: Fri, 21 Dec 2018 18:53:09 +0000
Message-ID: <52637.rc243663477@nixpkgs.nixlore.dev>
In-Reply-To: <52637.patch.81b5576ee7f4@nixpkgs.nixlore.dev>
References: <52637@nixpkgs.nixlore.dev> <52637.patch.81b5576ee7f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52637#discussion_r243663477
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/easywatch/default.nix b/pkgs/development/python-modules/easywatch/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1b40cjigv7s9qj8hxxy6yhwv0320z7qywrigwgkasgh80q0xgphc";
> +  };
> +
> +  propagatedBuildInputs = [ watchdog ];
> +

There's no tests, so we need to disable the `checkPhase` with

```nix
doCheck = false;
```
