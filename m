From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cinnamon.xapps: init at 1.6.8
Date: Fri, 13 Dec 2019 10:23:18 +0000
Message-ID: <75138.rc357577434@nixpkgs.nixlore.dev>
In-Reply-To: <75138.patch.580a6f492abd@nixpkgs.nixlore.dev>
References: <75138@nixpkgs.nixlore.dev> <75138.patch.580a6f492abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75138#discussion_r357577434
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5424,6 +5424,8 @@ in {
>  
>    xapian = callPackage ../development/python-modules/xapian { xapian = pkgs.xapian; };
>  
> +  xapp = callPackage ../development/python-modules/xapp { };

```suggestion
  xapp = callPackage ../development/python-modules/xapp {
    inherit (pkgs) gtk3 gobject-introspection polkit;
    inherit (pkgs.cinnamon) xapps;
  };
```
