From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.websocket-client: run tests
Date: Thu, 31 Dec 2026 02:51:48 +0000
Message-ID: <604039.rc5105496923@nixpkgs.nixlore.dev>
In-Reply-To: <604039.patch.34e9bf9ad516@nixpkgs.nixlore.dev>
References: <604039@nixpkgs.nixlore.dev> <604039.patch.34e9bf9ad516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604039#discussion_r5105496923
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/websocket-client/default.nix b/pkgs/development/python-modules/websocket-client/default.nix
> @@ -27,16 +28,22 @@ buildPythonPackage rec {
> [...]
>    };
>  
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  pytestFlags = [

```suggestion
  enabledTestPaths = [
```
