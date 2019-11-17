From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pavucontrol, waybar: Use system style
Date: Sun, 17 Nov 2019 12:37:06 +0000
Message-ID: <73548.rc347133907@nixpkgs.nixlore.dev>
In-Reply-To: <73548.patch.475e516e2a28@nixpkgs.nixlore.dev>
References: <73548@nixpkgs.nixlore.dev> <73548.patch.475e516e2a28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73548#discussion_r347133907
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pavucontrol/default.nix b/pkgs/applications/audio/pavucontrol/default.nix
> @@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [ libpulseaudio gtkmm3 libcanberra-gtk3 makeWrapper

You should remove `makeWrapper` and `preFixup` since that is already handled by `wrapGAppsHook`.
