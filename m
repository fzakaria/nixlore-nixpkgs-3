From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evelens: init at 1.5.5
Date: Sun, 13 Dec 2026 17:38:44 +0000
Message-ID: <601820.rc4905319097@nixpkgs.nixlore.dev>
In-Reply-To: <601820.patch.e039f479833b@nixpkgs.nixlore.dev>
References: <601820@nixpkgs.nixlore.dev> <601820.patch.e039f479833b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601820#discussion_r4905319097
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213173844.Ce-dddUZnt1S0jLMZhYxEHhTFX4RkLh3gx_4a19RKgE@z>

> diff --git a/pkgs/by-name/ev/evelens/package.nix b/pkgs/by-name/ev/evelens/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +  postPatch = ''
> +    # global.json pins an SDK feature band that may not be available in nixpkgs
> +    rm global.json
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/share/icons/hicolor/256x256/apps
> +    cp ${finalAttrs.src}/installer/icons/evelens-256.png $out/share/icons/hicolor/256x256/apps/evelens.png

```suggestion
    cp installer/icons/evelens-256.png $out/share/icons/hicolor/256x256/apps/evelens.png
```
