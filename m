From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustpbx: init at 0.5.2-rc
Date: Mon, 14 Dec 2026 09:55:45 +0000
Message-ID: <599123.rc4911116218@nixpkgs.nixlore.dev>
In-Reply-To: <599123.patch.f58a93ef2233@nixpkgs.nixlore.dev>
References: <599123@nixpkgs.nixlore.dev> <599123.patch.f58a93ef2233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599123#discussion_r4911116218
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214095545.JonpJlAuJl6Ap3wE5WZMNXv6Ktzs6lQHq1ij6xlTyck@z>

> diff --git a/pkgs/by-name/ru/rustpbx/package.nix b/pkgs/by-name/ru/rustpbx/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  preBuild = "unset AWS_LC_SYS_USE_SYSTEM;";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A PBX written by rust";
> +    homepage = "https://github.com/restsend/rustpbx";
> +    changelog = "https://github.com/restsend/rustpbx/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/restsend/rustpbx/releases/tag/${finalAttrs.src.tag}";
```
