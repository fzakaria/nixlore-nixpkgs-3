From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.easysnmp: init at 0.2.5; python3Packages.poster3: init at 0.8.1
Date: Thu, 31 Oct 2019 21:39:58 +0000
Message-ID: <66645.rc341377406@nixpkgs.nixlore.dev>
In-Reply-To: <66645.patch.1f11ee1a289b@nixpkgs.nixlore.dev>
References: <66645@nixpkgs.nixlore.dev> <66645.patch.1f11ee1a289b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66645#discussion_r341377406
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poster3/default.nix b/pkgs/development/python-modules/poster3/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, webob
> +, pyopenssl
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "poster3";
> +  version = "0.8.1";
> +  format = "wheel";

add a comment about wheel format, it's the last option
```suggestion
  format = "wheel"; # only redistributable available
```
