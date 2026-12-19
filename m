From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dux-edit: init at 2.2.1
Date: Sat, 19 Dec 2026 11:57:29 +0000
Message-ID: <604582.rc4987708431@nixpkgs.nixlore.dev>
In-Reply-To: <604582.patch.800f1c0c1112@nixpkgs.nixlore.dev>
References: <604582@nixpkgs.nixlore.dev> <604582.patch.800f1c0c1112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604582#discussion_r4987708431
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219115729.fE8TWxNrf6RS9zuI3Lj1tEHlBECqaRcGOEg9oI2Sdxs@z>

> diff --git a/pkgs/by-name/du/dux-edit/package.nix b/pkgs/by-name/du/dux-edit/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    homepage = "https://github.com/duxlabs-dev/dux-edit";
> +    changelog = "https://github.com/duxlabs-dev/dux-edit/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    teams = [ lib.teams.duxlabs ];
> +    mainProgram = "dedit";
> +    platforms = lib.platforms.linux;
> +  };
> +})

```suggestion
  meta = {
    description = "Text and document editor for the Dux desktop";
    homepage = "https://github.com/duxlabs-dev/dux-edit";
    changelog = "https://github.com/duxlabs-dev/dux-edit/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.mit;
    teams = with lib.teams; [ duxlabs ];
    maintainers = with lib.maintainers; [ ]; 
    mainProgram = "dedit";
    platforms = lib.platforms.linux;
  };
})
```
Don't you want to add yourself to this package, because you're the contributer?
