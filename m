From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rhine-music: init at 1.3.25
Date: Mon, 23 Nov 2026 15:20:36 +0000
Message-ID: <587941.rc4667816007@nixpkgs.nixlore.dev>
In-Reply-To: <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
References: <587941@nixpkgs.nixlore.dev> <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587941#discussion_r4667816007
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123152036.xvX-UKUl70eaMoVFSOqOHLIzOXBxt2jcU5mWuBNzuPU@z>

> diff --git a/pkgs/by-name/rh/rhine-music/package.nix b/pkgs/by-name/rh/rhine-music/package.nix
> @@ -0,0 +1,207 @@
> [...]
> +      terminal = false;
> +      categories = [
> +        "AudioVideo"
> +        "Audio"
> +        "Player"
> +      ];
> +      startupWMClass = "RhineMusicDatabase";
> +    })

Let's keep the default `Comment` in English using `finalAttrs.meta.description`, and move the Chinese text into `Comment[zh_CN]` via `extraConfig`:

```suggestion
      comment = finalAttrs.meta.description;
      exec = "RhineMusicDatabase %U";
      icon = "rhine-music-database";
      terminal = false;
      categories = [
        "AudioVideo"
        "Audio"
        "Player"
      ];
      startupWMClass = "RhineMusicDatabase";
      extraConfig = {
        "Comment[zh_CN]" = "原生音乐资料库";
      };
```
