From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gam: 7.43.04 -> 7.57.03
Date: Fri, 01 Jan 2027 14:26:39 +0000
Message-ID: <606632.rc5117054454@nixpkgs.nixlore.dev>
In-Reply-To: <606632.patch.88ae4be5dcb3@nixpkgs.nixlore.dev>
References: <606632@nixpkgs.nixlore.dev> <606632.patch.88ae4be5dcb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606632#discussion_r5117054454
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
> @@ -44,33 +67,32 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
> [...]
>  
> -  passthru.updateScript = nix-update-script { };
> +  # Python project is called gam7
> +  dontCheckPythonMetadata = true;
> +
> +  passthru = {
> +    # Replacement for httplib2 that only gam uses.
> +    modern-httplib2 = python3.pkgs.callPackage ./modern-httplib2.nix { };

```suggestion
```
