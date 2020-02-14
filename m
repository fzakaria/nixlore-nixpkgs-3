From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pproxy: init at 2.3.2
Date: Fri, 14 Feb 2020 07:11:20 +0000
Message-ID: <78899.rc379278740@nixpkgs.nixlore.dev>
In-Reply-To: <78899.patch.66bc57fd0d2d@nixpkgs.nixlore.dev>
References: <78899@nixpkgs.nixlore.dev> <78899.patch.66bc57fd0d2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78899#discussion_r379278740
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pproxy/default.nix b/pkgs/development/python-modules/pproxy/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, uvloop
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pproxy";
> +  version = "2.3.2";
> +
> +  disabled = pythonOlder "3";

```suggestion
  disabled = isPy27;
```
