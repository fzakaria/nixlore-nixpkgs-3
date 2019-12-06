From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.transformers: init at 2.2.1
Date: Fri, 06 Dec 2019 21:36:00 +0000
Message-ID: <75106.rc355040703@nixpkgs.nixlore.dev>
In-Reply-To: <75106.patch.0ca68b6e7254@nixpkgs.nixlore.dev>
References: <75106@nixpkgs.nixlore.dev> <75106.patch.0ca68b6e7254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75106#discussion_r355040703
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentencepiece/default.nix b/pkgs/development/python-modules/sentencepiece/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +, stdenv
> +, sentencepiece
> +, pkgconfig
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sentencepiece";
> +  inherit (sentencepiece) version src meta;

I would probably break this out into a separate commit as well:
```
pythonPackages.sentencepiece: init at 0.1.84
```
