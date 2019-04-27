From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Sat, 27 Apr 2019 09:16:27 +0000
Message-ID: <59999.rc279149225@nixpkgs.nixlore.dev>
In-Reply-To: <59999.patch.076a4b662cd7@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.patch.076a4b662cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r279149225
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/swt/default.nix b/pkgs/development/libraries/java/swt/default.nix
> @@ -1,72 +1,120 @@
> [...]
> +    (cd out && jar -c *) > "$out/jars/swt.jar"
>    '';
>  
>    meta = with stdenv.lib; {
>      homepage = http://www.eclipse.org/swt/;
> -    description = "An widget toolkit for Java to access the user-interface facilities of the operating systems on which it is implemented";
> -    license = licenses.epl10;
> +    description = "An widget toolkit for Java to access the user-interface " +

```
description = "A widget toolkit for Java";
longDescription = ''
  This widget toolkit allows Java to access the user-interface
  facilities of the operating systems on which it is implemented.
'';
```
