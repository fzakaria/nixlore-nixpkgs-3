From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: add enableStatic argument
Date: Fri, 22 Jun 2018 15:57:00 +0000
Message-ID: <42380.rc197491296@nixpkgs.nixlore.dev>
In-Reply-To: <42380@nixpkgs.nixlore.dev>
References: <42380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42380#discussion_r197491296
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10708,6 +10708,10 @@ with pkgs;
>      '';
>    };
>  
> +  libxml2Static = appendToName "static" (libxml2.override {

I would prefer to leave this out of all-packages.nix and just have people override it in their own configs.
