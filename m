From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jrnl: 1.9.8 -> 2.4.2
Date: Fri, 15 May 2020 04:37:58 +0000
Message-ID: <87793.rc425561694@nixpkgs.nixlore.dev>
In-Reply-To: <87793.patch.75c35b93c156@nixpkgs.nixlore.dev>
References: <87793@nixpkgs.nixlore.dev> <87793.patch.75c35b93c156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87793#discussion_r425561694
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asteval/default.nix b/pkgs/development/python-modules/asteval/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +, pytest
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "asteval";
> +  version = "0.9.18";

```suggestion
  version = "0.9.18";
  disabled = isPy27;
```
