From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prospector: init and 1.2.0 + dependencies
Date: Sun, 12 Jan 2020 21:12:01 +0000
Message-ID: <77424.rc365611196@nixpkgs.nixlore.dev>
In-Reply-To: <77424.rc365348581@nixpkgs.nixlore.dev>
References: <77424@nixpkgs.nixlore.dev> <77424.rc365348581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77424#discussion_r365611196
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setoptconf/default.nix b/pkgs/development/python-modules/setoptconf/default.nix
> @@ -0,0 +1,26 @@
> +{ buildPythonPackage
> +, fetchPypi
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "setoptconf";
> +  version = "0.2.0";

just have it alongside prospector in pkgs/development/tools/prospector/setoptconf.nix.

and just do:

```
  setoptconf = python3.pkgs.callPackage ./setoptconf.nix
```
