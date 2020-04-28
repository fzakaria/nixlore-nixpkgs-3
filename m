From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkcdpass: make available as application
Date: Tue, 28 Apr 2020 22:49:05 +0000
Message-ID: <85487.rc416969974@nixpkgs.nixlore.dev>
In-Reply-To: <85487.rc416957681@nixpkgs.nixlore.dev>
References: <85487@nixpkgs.nixlore.dev> <85487.rc416957681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85487#discussion_r416969974
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7474,6 +7474,8 @@ in
>  
>    xfstests = callPackage ../tools/misc/xfstests { };
>  
> +  xkcdpass = with pythonPackages; toPythonApplication xkcdpass;

Hmm ... maybe not.

I placed the new package by looking for [the position of `pwgen`](https://github.com/NixOS/nixpkgs/blob/f448ba9f6b404e2314e784a9b2d8a15c30aa3871/pkgs/top-level/all-packages.nix#L6075-L6077) (a tool serving a similar purpose) ...
https://github.com/NixOS/nixpkgs/blob/f448ba9f6b404e2314e784a9b2d8a15c30aa3871/pkgs/top-level/all-packages.nix#L6074-L6078
...  and then scrolling forward to `x...`.

However, if I search for the section titles marked by `###`, it seems that this is in section "DEVELOPMENT / EMSCRIPTEN"
https://github.com/NixOS/nixpkgs/blob/f448ba9f6b404e2314e784a9b2d8a15c30aa3871/pkgs/top-level/all-packages.nix#L3132-L7826
which doesn't seem like the right category.

I guess "TOOLS" would be a better fit?
https://github.com/NixOS/nixpkgs/blob/f448ba9f6b404e2314e784a9b2d8a15c30aa3871/pkgs/top-level/all-packages.nix#L506-L3131
