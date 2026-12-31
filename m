From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayward: init at 26.12.2
Date: Thu, 31 Dec 2026 15:15:41 +0000
Message-ID: <608924.rc5110310111@nixpkgs.nixlore.dev>
In-Reply-To: <608924.patch.9be475bd84ff@nixpkgs.nixlore.dev>
References: <608924@nixpkgs.nixlore.dev> <608924.patch.9be475bd84ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608924#discussion_r5110310111
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231151541.CSvgaDgfYaTi1cFNbG1GGiQZCybcs6QTwThSDA09wG4@z>

> diff --git a/pkgs/by-name/sw/swayward/package.nix b/pkgs/by-name/sw/swayward/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +    libinput
> +    libxkbcommon
> +    pango
> +    python3
> +    seatd
> +    wayland
> +  ]
> +  ++ lib.optional (withDbus || withScreencastSupport || withSystemd) dbus

```suggestion
  ++ lib.optional (withDbus) dbus
```
The `||` is actually an `or` statement. Idiomatically I would the `dbus` package only expect, if `withDbus` is `true`
