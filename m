From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qreactor: update and rename to qt-reactor 0.6.1
Date: Tue, 29 Dec 2026 22:04:15 +0000
Message-ID: <609126.rc5091669214@nixpkgs.nixlore.dev>
In-Reply-To: <609126.patch.fc754f059205@nixpkgs.nixlore.dev>
References: <609126@nixpkgs.nixlore.dev> <609126.patch.fc754f059205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609126#discussion_r5091669214
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229220415.ZiQN9f4lTSghnyNdZ6kY0YvvZbIafwWJVTIWpY4Ryp0@z>

> diff --git a/pkgs/development/python-modules/qt-reactor/default.nix b/pkgs/development/python-modules/qt-reactor/default.nix
> @@ -7,16 +7,16 @@
> [...]
>  }:
>  
> -buildPythonPackage {
> -  pname = "qreactor-unstable";
> +buildPythonPackage (finalAttrs: {
> +  pname = "qt-reactor";
>    version = "0.6.1";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
and use `build-system`
