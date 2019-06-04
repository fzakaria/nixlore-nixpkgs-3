From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.strict-rfc3339: init at 0.7
Date: Tue, 04 Jun 2019 20:53:56 +0000
Message-ID: <62313.rc290492743@nixpkgs.nixlore.dev>
In-Reply-To: <62313.patch.ee1be1207170@nixpkgs.nixlore.dev>
References: <62313@nixpkgs.nixlore.dev> <62313.patch.ee1be1207170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62313#discussion_r290492743
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/strict-rfc3339/default.nix b/pkgs/development/python-modules/strict-rfc3339/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  pname = "strict-rfc3339";
> +  version = "0.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "5cad17bedfc3af57b399db0fed32771f18fc54bbd917e85546088607ac5e1277";
> +  };
> +

Sorry, realized there's no tests in tarball so we should disable the `checkPhase`
```suggestion
doCheck = false;
```
