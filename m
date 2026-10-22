From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riven: init at 1.4.0
Date: Thu, 22 Oct 2026 14:05:29 +0000
Message-ID: <574363.rc4349304380@nixpkgs.nixlore.dev>
In-Reply-To: <574363.patch.f2e2c82943b9@nixpkgs.nixlore.dev>
References: <574363@nixpkgs.nixlore.dev> <574363.patch.f2e2c82943b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574363#discussion_r4349304380
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022140529.Lhx3sCY5ePPlsLM7As7HWmQBJ3VcFFVpf3vC2bli2do@z>

> diff --git a/pkgs/by-name/ri/riven/package.nix b/pkgs/by-name/ri/riven/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +    description = "Minecraft launcher and modpack toolkit";
> +    longDescription = ''
> +      Riven Launcher is a Minecraft launcher with its own modpack format:
> +      install and update packs by link, author them from the CLI or the
> +      launcher's developer section.
> +    '';
> +    homepage = "https://github.com/BX-Team/Riven";
> +    changelog = "https://github.com/BX-Team/Riven/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/BX-Team/Riven/releases/tag/${finalAttrs.src.tag}";
```
It uses `finalAttrs.src.tag` in the changelog URL.
This value is the same value that defines the source tag.

The old line built the tag from `finalAttrs.version`.
That method assumes the tag format is always `v<version>`.

The new line removes that assumption.
It uses one source of truth for both source and changelog.

This gives these benefits:
- It reduces maintenance work.
- It prevents mismatch between source and changelog.
- It keeps the URL correct if the upstream tag format changes.
- It makes the intent clear in the code.
