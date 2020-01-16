From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.dash: init at 1.8.0
Date: Thu, 16 Jan 2020 23:11:13 +0000
Message-ID: <77837.rc367696904@nixpkgs.nixlore.dev>
In-Reply-To: <77837.patch.fdb2d97288f5@nixpkgs.nixlore.dev>
References: <77837@nixpkgs.nixlore.dev> <77837.patch.fdb2d97288f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77837#discussion_r367696904
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash-core-components/default.nix b/pkgs/development/python-modules/dash-core-components/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +, fetchurl
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "dash-core-components";
> +  version = "1.7.0";
> +
> +  src = fetchurl {

There's already a helper for this, see https://github.com/NixOS/nixpkgs/blob/211ed174657712a00fd3bcabd590d2e7b7a25e10/pkgs/development/python-modules/requests/default.nix for an example
```suggestion
  src = fetchPypi {
```
