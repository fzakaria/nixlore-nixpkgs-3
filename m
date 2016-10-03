From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: use service files from upstream when possible
Date: Mon, 03 Oct 2016 08:56:15 +0000
Message-ID: <18973.rc81512282@nixpkgs.nixlore.dev>
In-Reply-To: <18973.patch.4fe5d061a06c@nixpkgs.nixlore.dev>
References: <18973@nixpkgs.nixlore.dev> <18973.patch.4fe5d061a06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18973#discussion_r81512282
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
> @@ -25,15 +25,28 @@ stdenv.mkDerivation rec {
> [...]
> -    mkdir -p $out/bin
> +    mkdir -p $out/bin $out/etc/systemd/{system,user}
> +
>      cp bin/* $out/bin
> +
> +    substitute etc/linux-systemd/system/syncthing-resume.service \
> +               $out/etc/systemd/system/syncthing-resume.service \
> +               --replace /usr/bin/pkill ${procps}/bin/pkill

adding this dependency by default possible breaks non-linux ports. see https://github.com/NixOS/nixpkgs/pull/19165
