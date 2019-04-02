From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Tue, 02 Apr 2019 21:48:46 +0000
Message-ID: <57027.rc271509222@nixpkgs.nixlore.dev>
In-Reply-To: <57027.rc271507513@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev> <57027.rc271507513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r271509222
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/taskwhisperer/default.nix b/pkgs/desktops/gnome-3/extensions/taskwhisperer/default.nix
> @@ -37,6 +37,7 @@ stdenv.mkDerivation rec {
>    meta = with stdenv.lib; {
>      description = "GNOME Shell TaskWarrior GUI";
>      license = licenses.gpl3Plus;
> +    broken = true; # Likely broken https://github.com/cinatic/taskwhisperer/issues/60

It would also allow us to switch `installPhase` for `makeFlags = ["INSTALLBASE=${placeholder ''out''}/share/gnome-shell/extensions"]`.
