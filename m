From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quodlibet: skip the python metadata check for the variant pnames
Date: Thu, 31 Dec 2026 14:01:12 +0000
Message-ID: <609177.rc5109746319@nixpkgs.nixlore.dev>
In-Reply-To: <609177.patch.5eed9976cfcc@nixpkgs.nixlore.dev>
References: <609177@nixpkgs.nixlore.dev> <609177.patch.5eed9976cfcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609177#discussion_r5109746319
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
> @@ -50,6 +50,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>    version = "4.7.1";
>    pyproject = true;
>  
> +  # the Python distribution is called quodlibet, only the derivation pname carries the variant suffix
> +  dontCheckPythonMetadata = tag != "";

Not blocking: I've a mild preference for testing against the values in `finalAttrs` rather than the arguments passed as a function, since that makes downstream `overrideAttrs` easier.

```suggestion
  dontCheckPythonMetadata = finalAttrs.pname != "quodlibet";
```
