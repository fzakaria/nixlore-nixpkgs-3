From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 25 Jan 2019 15:47:08 +0000
Message-ID: <44086.rc251031654@nixpkgs.nixlore.dev>
In-Reply-To: <44086@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r251031654
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inotify_simple/default.nix b/pkgs/development/python-modules/inotify_simple/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "inotify_simple";
> +  version = "1.1.8";
> +
> +  src = fetchPypi {
> +    inherit pname version;

```suggestion
    pname = "inotify_simple";
    inherit version;
```
