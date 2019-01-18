From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfsUnstable: 0.8.0-rc2 -> 0.8.0-rc3
Date: Fri, 18 Jan 2019 09:15:48 +0000
Message-ID: <54258.rc248971599@nixpkgs.nixlore.dev>
In-Reply-To: <54258.patch.1f2a3fe04000@nixpkgs.nixlore.dev>
References: <54258@nixpkgs.nixlore.dev> <54258.patch.1f2a3fe04000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54258#discussion_r248971599
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -93,6 +93,7 @@ let
>  
>        configureFlags = [
>          "--with-config=${configFile}"
> +        "--with-python=${python3}/bin/python3"

```suggestion
        "--with-python=${python3.interpreter}"
```
