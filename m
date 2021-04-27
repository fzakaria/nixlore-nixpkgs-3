From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add Themix GUI theme designer (a.k.a. Oomox) packages
Date: Tue, 27 Apr 2021 01:26:28 +0000
Message-ID: <87054.rc620770185@nixpkgs.nixlore.dev>
In-Reply-To: <87054.patch.76132f05251e@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev> <87054.patch.76132f05251e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054#discussion_r620770185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/themix/icons-papirus/default.nix b/pkgs/applications/misc/themix/icons-papirus/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = {
> +    description = "Papirus icons plugin for Themix GUI designer";
> +    inherit (themix-gui.meta)
> +    homepage
> +    license
> +    maintainers
> +    platforms;
> +  };

```suggestion
  meta = themix-gui.meta // {
    description = "Papirus icons plugin for Themix GUI designer";
  };
```
