From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add Themix GUI theme designer (a.k.a. Oomox) packages
Date: Tue, 27 Apr 2021 01:21:41 +0000
Message-ID: <87054.rc620766865@nixpkgs.nixlore.dev>
In-Reply-To: <87054.patch.9dd4ec7686cb@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev> <87054.patch.9dd4ec7686cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054#discussion_r620766865
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/themix/theme-oomox/default.nix b/pkgs/applications/misc/themix/theme-oomox/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  doCheck = false; 
> +
> +  makefile = "Makefile_oomox_plugin";
> +
> +  installFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
> +
> +  postInstall = ''
> +    cp -r __pycache__ "$out/opt/oomox/plugins/theme_oomox"/

```suggestion
    cp -r __pycache__ $out/opt/oomox/plugins/theme_oomox/
```
