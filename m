From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] remarkable-mouse: init at 5.2.1
Date: Tue, 28 Apr 2020 19:01:25 +0000
Message-ID: <85899.rc416851779@nixpkgs.nixlore.dev>
In-Reply-To: <85899.patch.e729bd808db2@nixpkgs.nixlore.dev>
References: <85899@nixpkgs.nixlore.dev> <85899.patch.e729bd808db2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85899#discussion_r416851779
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libevdev/default.nix b/pkgs/development/python-modules/libevdev/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "libevdev";
> +  version = "0.7";

```suggestion
  version = "0.7";
  disabled = isPy27;
```
