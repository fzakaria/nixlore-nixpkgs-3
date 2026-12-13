From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evelens: init at 1.5.5
Date: Sun, 13 Dec 2026 20:14:39 +0000
Message-ID: <601820.rc4906008610@nixpkgs.nixlore.dev>
In-Reply-To: <601820.patch.e039f479833b@nixpkgs.nixlore.dev>
References: <601820@nixpkgs.nixlore.dev> <601820.patch.e039f479833b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601820#discussion_r4906008610
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213201439.pR9XXS6lwA7esERT9ol1Kjl-4hGC9XxkEQ2QPAP6kwM@z>

> diff --git a/pkgs/by-name/ev/evelens/package.nix b/pkgs/by-name/ev/evelens/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +
> +    substituteInPlace src/EveLens.Avalonia/Services/StartupRegistrationService.cs \
> +      --replace-fail 'SyncLinux(runAtStartup);' '{ }'
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/share/icons/hicolor/256x256/apps
> +    cp installer/icons/evelens-256.png $out/share/icons/hicolor/256x256/apps/evelens.png

```suggestion
	install -Dm644 installer/icons/evelens-256.png $out/share/icons/hicolor/256x256/apps/evelens.png
```
