From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installIconsHook: init
Date: Thu, 26 Nov 2026 22:11:50 +0000
Message-ID: <527753.rc4713760724@nixpkgs.nixlore.dev>
In-Reply-To: <527753.patch.e3d64884cf8d@nixpkgs.nixlore.dev>
References: <527753@nixpkgs.nixlore.dev> <527753.patch.e3d64884cf8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527753#discussion_r4713760724
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/installIconsHook.section.md b/doc/hooks/installIconsHook.section.md
> @@ -0,0 +1,213 @@
> [...]
> +
> +This hook runs in the [`postInstall`](#var-stdenv-postInstall) stdenv phase.
> +
> +This hook will install the icons to the stdenv-standard prefix location.
> +
> +:::{.note}
> +This hook requires `__structuredAttrs` to be enabled.
> +:::

Instead of this hook this hook this hook this hook, try

```suggestion
`installIconsHook` attempts to detect icons in a project, and install them in the [standard freedesktop locations](https://specifications.freedesktop.org/icon-theme/latest/#directory_layout)

It runs in the [`postInstall`](#var-stdenv-postInstall) stdenv phase, and installs the icons to the stdenv-standard prefix location.

:::{.note}
`installIconsHook` requires `__structuredAttrs` to be enabled.
:::
```
