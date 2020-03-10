From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.testing-postgresql: init at unstable-2017-10-31
Date: Tue, 10 Mar 2020 17:18:40 +0000
Message-ID: <74716.rc390480194@nixpkgs.nixlore.dev>
In-Reply-To: <74716@nixpkgs.nixlore.dev>
References: <74716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74716#discussion_r390480194
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scramp/default.nix b/pkgs/development/python-modules/scramp/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, buildPythonPackage, pythonAtLeast, fetchFromGitHub, pytest }:
> +
> +buildPythonPackage rec {
> +  pname = "scramp";
> +  version = "1.1.0";
> +  disabled = !(pythonAtLeast "3.5");

```suggestion
  disabled = pythonOlder "3.5";
```
