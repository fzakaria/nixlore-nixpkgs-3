From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.5.1 -> 2.6.6
Date: Sat, 19 Dec 2026 16:07:42 +0000
Message-ID: <603606.rc4988712267@nixpkgs.nixlore.dev>
In-Reply-To: <603606.patch.b25789cb4280@nixpkgs.nixlore.dev>
References: <603606@nixpkgs.nixlore.dev> <603606.patch.b25789cb4280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603606#discussion_r4988712267
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219160742.BuHtAULQcAbyohpkNWwpd5PJ3gvmGH8EIfZHRHHrCpQ@z>

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -1,227 +1,370 @@
> [...]
> -    actool
> -  ]
> -  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
> -    autoPatchelfHook
> -    copyDesktopItems
> -  ];
> +    nativeBuildInputs = [
> +      git

```suggestion
      gitMinimal
```
