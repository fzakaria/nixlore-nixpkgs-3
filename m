From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-ext-applet-now-playing: init at 0.2.1
Date: Fri, 25 Dec 2026 20:10:11 +0000
Message-ID: <601846.rc5056922354@nixpkgs.nixlore.dev>
In-Reply-To: <601846.patch.35f6a06e93d4@nixpkgs.nixlore.dev>
References: <601846@nixpkgs.nixlore.dev> <601846.patch.35f6a06e93d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601846#discussion_r5056922354
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-ext-applet-now-playing/package.nix b/pkgs/by-name/co/cosmic-ext-applet-now-playing/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    changelog = "https://github.com/cosmic-utils/cosmic-ext-applet-now-playing/releases/tag/v0.2.1";

This should use `finalAttrs.version`.
