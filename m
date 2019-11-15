From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.archinfo: init at 8.19.10.30
Date: Fri, 15 Nov 2019 17:27:06 +0000
Message-ID: <73464.rc346931046@nixpkgs.nixlore.dev>
In-Reply-To: <73464.patch.a93a842e6fd6@nixpkgs.nixlore.dev>
References: <73464@nixpkgs.nixlore.dev> <73464.patch.a93a842e6fd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73464#discussion_r346931046
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/archinfo/default.nix b/pkgs/development/python-modules/archinfo/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, fetchFromGitHub
> +, nose
> +, pkgs
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "archinfo";
> +  version = "8.19.10.30";

```suggestion
  version = "8.19.10.30";
  disabled = !isPy3k;
```
