From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hylki: init at 1.43.1
Date: Sat, 10 Oct 2026 20:02:23 +0000
Message-ID: <572329.rc4239023793@nixpkgs.nixlore.dev>
In-Reply-To: <572329@nixpkgs.nixlore.dev>
References: <572329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572329#discussion_r4239023793
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261010200223.Yr6g_RU4gLfPJT3MRA5LsPg4FIn8Qef_AKPyW8Oa5CY@z>

> diff --git a/pkgs/by-name/hy/hylki/package.nix b/pkgs/by-name/hy/hylki/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "GNOME-native email client built with Rust and libadwaita";
> +    homepage = "https://hyprlab.co/hylki/";
> +    changelog = "https://github.com/hyprlab/hylki/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    license = lib.licenses.agpl3Only;

```suggestion
    license = lib.licenses.agpl3Plus;
```
Source: https://github.com/hyprlab/hylki/blob/0c0fb1c00eb2c6fa7d6ce8c2d72ab1ed25896cff/Cargo.toml#L6

In addition to chvp's comments.
