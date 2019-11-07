From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix allowUnfreePredicate example following the introduction of pname.
Date: Thu, 07 Nov 2019 19:46:28 +0000
Message-ID: <72981.rc343840126@nixpkgs.nixlore.dev>
In-Reply-To: <72981.patch.b9ac3655fa80@nixpkgs.nixlore.dev>
References: <72981@nixpkgs.nixlore.dev> <72981.patch.b9ac3655fa80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72981#discussion_r343840126
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.xml b/doc/using/configuration.xml
> @@ -142,7 +142,7 @@
>  <programlisting>
>  {
>    allowUnfreePredicate = (pkg: builtins.elem
> -    (builtins.parseDrvName pkg.name).name [
> +    (if pkg ? pname then pkg.pname else (builtins.parseDrvName pkg.name).name) [

Nix supports a special "or" syntax for this
```suggestion
    (pkg.pname or (builtins.parseDrvName pkg.name).name) [
```
