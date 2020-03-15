From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP gnomeExtensions.text-translator: init at unstable-2020-02-25
Date: Sun, 15 Mar 2020 19:24:07 +0000
Message-ID: <81079.rc392704114@nixpkgs.nixlore.dev>
In-Reply-To: <81079.rc392694146@nixpkgs.nixlore.dev>
References: <81079@nixpkgs.nixlore.dev> <81079.rc392694146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81079#discussion_r392704114
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/text-translator/default.nix b/pkgs/desktops/gnome-3/extensions/text-translator/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  patches = [
> +    (substituteAll {
> +      src = ./fix-trans.patch;
> +      trans = "${translate-shell}/bin/trans";
> +    })
> +  ];
> +
> +  nativeBuildInputs = with pkgs; [

Does opening preferences from GNOME Tweaks work then? Might want to run them from Terminal and check the console output.
