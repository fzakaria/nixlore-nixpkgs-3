From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.10.4 -> 2026.11.1
Date: Fri, 01 Jan 2027 00:35:54 +0000
Message-ID: <583840.rc5113793495@nixpkgs.nixlore.dev>
In-Reply-To: <583840.patch.7f7fa763267c@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev> <583840.patch.7f7fa763267c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840#discussion_r5113793495
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/python-modules/hassfest/default.nix b/pkgs/servers/home-assistant/python-modules/hassfest/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "hassfest" ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    ruff

Was this not put in `dependencies` on purpose?
https://github.com/home-assistant/core/blob/fa6bf8a76258bf51b9fecfc80e38f748ad04685e/packages/hassfest/pyproject.toml#L8
