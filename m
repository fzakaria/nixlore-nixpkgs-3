From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.ssreflect: refactor choice of source version
Date: Mon, 05 Nov 2018 16:08:01 +0000
Message-ID: <49780.rc230808900@nixpkgs.nixlore.dev>
In-Reply-To: <49780.patch.5b813ebbc40a@nixpkgs.nixlore.dev>
References: <49780@nixpkgs.nixlore.dev> <49780.patch.5b813ebbc40a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49780#discussion_r230808900
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp/default.nix b/pkgs/development/coq-modules/mathcomp/default.nix
> @@ -4,24 +4,18 @@
> [...]
> +    sha256 = "05zgyi4wmasi1rcyn5jq42w0bi9713q9m8dl1fdgl66nmacixh39";
> +  }
> +  else if stdenv.lib.versionAtLeast coq.coq-version "8.5" then
> +  {
> +    version = "1.6.1";
> +    sha256 = "1j9ylggjzrxz1i2hdl2yhsvmvy5z6l4rprwx7604401080p5sgjw";
> +  }
> +  else throw "No version of math-comp is available for Coq ${coq-version}";

```suggestion
  else throw "No version of math-comp is available for Coq ${coq.coq-version}";
```
