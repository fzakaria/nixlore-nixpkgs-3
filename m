From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sslyze: init at 3.0.7
Date: Wed, 27 May 2020 21:55:26 +0000
Message-ID: <89034.rc431465350@nixpkgs.nixlore.dev>
In-Reply-To: <89034.patch.343f68985420@nixpkgs.nixlore.dev>
References: <89034@nixpkgs.nixlore.dev> <89034.patch.343f68985420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89034#discussion_r431465350
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tls-parser/default.nix b/pkgs/development/python-modules/tls-parser/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, lib, fetchFromGitHub, buildPythonPackage }:
> +
> +buildPythonPackage rec {
> +  name = "tls-parser";
> +  version = "1.2.1";

```suggestion
  version = "1.2.1";
  disabled = isPy27;
```
```
  ERROR: Could not find a version that satisfies the requirement typing; python_version < "3.5" (from tls-parser==1.2.1) (from versions: none)
  ERROR: No matching distribution found for typing; python_version < "3.5" (from tls-parser==1.2.1)
cannot build derivation '/nix/store/14186w0z9q9kfqripya4prc7w6m7dj5b-env.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/14186w0z9q9kfqripya4prc7w6m7dj5b-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/89034
1 package failed to build:
python27Packages.tls-parser
```
