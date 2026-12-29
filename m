From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayward: init at 26.12.2
Date: Tue, 29 Dec 2026 14:19:27 +0000
Message-ID: <608924.rc5086872485@nixpkgs.nixlore.dev>
In-Reply-To: <608924.patch.9be475bd84ff@nixpkgs.nixlore.dev>
References: <608924@nixpkgs.nixlore.dev> <608924.patch.9be475bd84ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608924#discussion_r5086872485
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229141927.XOZi93VqmwIScp4WBHNXeWIyBOYEzXdTqxDbHBW8qik@z>

> diff --git a/pkgs/by-name/sw/swayward/package.nix b/pkgs/by-name/sw/swayward/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +      ];
> +    };
> +  };
> +
> +  meta = {
> +    description = "i3/sway-compatible Wayland compositor based on niri";
> +    homepage = "https://github.com/swayward-wm/swayward";
> +    changelog = "https://github.com/swayward-wm/swayward/releases/tag/swayward-v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/swayward-wm/swayward/releases/tag/swayward-${finalAttrs.src.tag}";
```
