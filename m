From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gixy: 0.1.21 -> 0.13.0; RFC: switch to maintained fork
Date: Sat, 23 May 2026 22:24:36 +0000
Message-ID: <471466.rc3293561517@nixpkgs.nixlore.dev>
In-Reply-To: <471466.patch.8f3eaebb1148@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev> <471466.patch.8f3eaebb1148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466#discussion_r3293561517
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260523222436.ctlborHhed_GVWcwxB9HIOVvQbA9oD_yxHycg3aR9hI@z>

> diff --git a/pkgs/by-name/gi/gixy/package.nix b/pkgs/by-name/gi/gixy/package.nix
> @@ -1,80 +1,52 @@
> [...]
> -
> -  build-system = [ python.pkgs.setuptools ];
> +  build-system = [ python3Packages.setuptools ];
>  
> -  dependencies = with python.pkgs; [
> +  dependencies = with python3Packages; [
> +    crossplane
>      cached-property

```suggestion
```
only required for python 3.8 or less
