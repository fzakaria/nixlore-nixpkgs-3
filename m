From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayward: init at 26.10.0-beta.5
Date: Tue, 29 Dec 2026 14:21:42 +0000
Message-ID: <608924.rc5086896803@nixpkgs.nixlore.dev>
In-Reply-To: <608924.patch.7d83d7a2b729@nixpkgs.nixlore.dev>
References: <608924@nixpkgs.nixlore.dev> <608924.patch.7d83d7a2b729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608924#discussion_r5086896803
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229142142.cTYV3IbUGADz-5gdrj7p-u4NwMjzzS8Oqiil6qUINSE@z>

> diff --git a/pkgs/by-name/sw/swayward/package.nix b/pkgs/by-name/sw/swayward/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +      --bash <($out/bin/swayward completions bash) \
> +      --fish <($out/bin/swayward completions fish) \
> +      --nushell <($out/bin/swayward completions nushell) \
> +      --zsh <($out/bin/swayward completions zsh)
> +
> +    install -Dm755 contrib/sway-to-kdl $out/bin/swayward-sway-to-kdl
> +    install -Dm644 resources/swayward.desktop -t $out/share/wayland-sessions
> +    install -Dm644 resources/swayward-portals.conf -t $out/share/xdg-desktop-portal

this looks like a `cmakeFlag`. maybe you want to add a `cmakeFlags` attribute.
