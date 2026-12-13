From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmrs-gui: init at 2.3.0
Date: Sun, 13 Dec 2026 02:12:25 +0000
Message-ID: <601343.rc4901804239@nixpkgs.nixlore.dev>
In-Reply-To: <601343.patch.1cc85d52cbe4@nixpkgs.nixlore.dev>
References: <601343@nixpkgs.nixlore.dev> <601343.patch.1cc85d52cbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601343#discussion_r4901804239
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213021225.2Q8E7XSN2m0grfddxmQZSUFNGnKPiEoNbPRO0wcIP1Y@z>

> diff --git a/pkgs/by-name/nm/nmrs-gui/package.nix b/pkgs/by-name/nm/nmrs-gui/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    install -Dm644 nmrs.desktop -t $out/share/applications
> +    install -Dm644 assets/nmrs.svg -t $out/share/icons/hicolor/scalable/apps
> +    install -Dm644 nmrs-tray.service -t $out/lib/systemd/user
> +    substituteInPlace $out/lib/systemd/user/nmrs-tray.service \
> +      --replace-fail /usr/bin/nmrs-gui $out/bin/nmrs-gui
> +  '';
> +
> +  # These are dlopen()ed at runtime

If these are dlopened at runtime then isn’t the correct behavior to wrap the final program. Iirc a program can’t access its rpaths at runtime
