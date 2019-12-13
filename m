From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cinnamon.xapps: init at 1.6.8
Date: Fri, 13 Dec 2019 10:22:55 +0000
Message-ID: <75138.rc357577216@nixpkgs.nixlore.dev>
In-Reply-To: <75138.patch.580a6f492abd@nixpkgs.nixlore.dev>
References: <75138@nixpkgs.nixlore.dev> <75138.patch.580a6f492abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75138#discussion_r357577216
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xapp/default.nix b/pkgs/development/python-modules/xapp/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  propagatedBuildInputs = [
> +    psutil
> +    pygobject3
> +    pkgs.gtk3
> +    pkgs.gobject-introspection
> +    pkgs.cinnamon.xapps
> +    pkgs.polkit
> +  ];

please import the packages directly

```
  propagatedBuildInputs = [
    psutil
    pygobject3
    gtk3
    gobject-introspection
    xapps
    polkit
  ];
```
