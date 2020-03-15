From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP gnomeExtensions.text-translator: init at unstable-2020-02-25
Date: Sun, 15 Mar 2020 18:23:47 +0000
Message-ID: <81079.rc392699234@nixpkgs.nixlore.dev>
In-Reply-To: <81079.rc392694146@nixpkgs.nixlore.dev>
References: <81079@nixpkgs.nixlore.dev> <81079.rc392694146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81079#discussion_r392699234
X-GitHub-Login: ericdallo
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

@jtojnar, I think this package doesn't need this buildInputs, I removed them and built the derivation again in qemu and it seems to work correctly, should I just remove these inputs? The extension doesn't seems to need it, right?
I just added because I thought it was really necessary checking [here](https://github.com/gufoe/text-translator/blob/master/extension.js#L14), am I missing something?
