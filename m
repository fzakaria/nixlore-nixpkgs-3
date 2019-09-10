From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Blink + dependencies: update 3.0.3 -> 3.2.0
Date: Tue, 10 Sep 2019 23:24:02 +0000
Message-ID: <68405.rc323003230@nixpkgs.nixlore.dev>
In-Reply-To: <68405.patch.5c62f526d5b3@nixpkgs.nixlore.dev>
References: <68405@nixpkgs.nixlore.dev> <68405.patch.5c62f526d5b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68405#discussion_r323003230
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/blink/default.nix b/pkgs/applications/networking/instant-messengers/blink/default.nix
> @@ -30,8 +38,12 @@ pythonPackages.buildPythonApplication rec {
>      categories = "Application;Internet;";
>    };
>  
> +  dontWrapQtApps = true;
> +
> +  makeWrapperArgs = [ "\${qtWrapperArgs[@]}" ];

```suggestion
  makeWrapperArgs = [ 
    "\${qtWrapperArgs[@]}"
    "--prefix LD_LIBRARY_PATH ":" ${gnutls.out}/lib"
  ];
```
