From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.nixpart0: disable for python3
Date: Thu, 29 Aug 2019 07:20:15 +0000
Message-ID: <67665.rc318919338@nixpkgs.nixlore.dev>
In-Reply-To: <67665.patch.f4107784d2e1@nixpkgs.nixlore.dev>
References: <67665@nixpkgs.nixlore.dev> <67665.patch.f4107784d2e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67665#discussion_r318919338
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/nixpart/0.4/default.nix b/pkgs/tools/filesystems/nixpart/0.4/default.nix
> @@ -66,10 +67,11 @@ in buildPythonApplication rec {
>  
>    doCheck = false;
>  
> -  meta = {
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/aszlig/nixpart";

```suggestion
    homepage = "https://github.com/NixOS/nixpart";
```
