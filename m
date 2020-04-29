From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.window-is-ready-remover: init at unstable-2020-03-25
Date: Wed, 29 Apr 2020 23:17:34 +0000
Message-ID: <86361.rc417667123@nixpkgs.nixlore.dev>
In-Reply-To: <86361.patch.e523407d8006@nixpkgs.nixlore.dev>
References: <86361@nixpkgs.nixlore.dev> <86361.patch.e523407d8006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86361#discussion_r417667123
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/window-is-ready-remover/default.nix b/pkgs/desktops/gnome-3/extensions/window-is-ready-remover/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/share/gnome-shell/extensions/
> +    cp -r ${uuid} $out/share/gnome-shell/extensions/${uuid}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Removes window is ready Notification";
> +    homepage = "https://github.com/nunofarruca/WindowIsReady_Remover";

No license means All rights reserved so we cannot provide it to users.
