From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-shell-extension-pixel-saver: init at 1.10
Date: Wed, 24 Jan 2018 02:12:30 +0000
Message-ID: <34185.rc163437583@nixpkgs.nixlore.dev>
In-Reply-To: <34185.patch.d48e704e38bc@nixpkgs.nixlore.dev>
References: <34185@nixpkgs.nixlore.dev> <34185.patch.d48e704e38bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34185#discussion_r163437583
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/pixel-saver/default.nix b/pkgs/desktops/gnome-3/extensions/pixel-saver/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    mkdir -p $out/share/gnome-shell/extensions
> +    cp -r ${uuid} $out/share/gnome-shell/extensions
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Pixel Saver is designed to save pixel by fusing activity bar and title bar in a natural way";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jonafato ];

Could you add the platforms attribute? https://nixos.org/nixpkgs/manual/#idm140737317010160
