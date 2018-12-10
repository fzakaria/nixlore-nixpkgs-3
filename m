From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slither: init at 0.3.0
Date: Mon, 10 Dec 2018 21:37:08 +0000
Message-ID: <50957.rc240389855@nixpkgs.nixlore.dev>
In-Reply-To: <50957.patch.88762d85cfb8@nixpkgs.nixlore.dev>
References: <50957@nixpkgs.nixlore.dev> <50957.patch.88762d85cfb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50957#discussion_r240389855
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slither-analyzer/default.nix b/pkgs/development/python-modules/slither-analyzer/default.nix
> @@ -0,0 +1,41 @@
> +{

We prefer to format this like
```
{ lib
, buildPythonPackage
, fetchPypi
, makeWrapper
, prettytable
, pythonOlder
, solc
}:
```

or even all on one line like
```
{ lib, buildPythonPackage, fetchPypi, makeWrapper, prettytable, pythonOlder, solc }:
```
