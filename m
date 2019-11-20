From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: use modify_system=true
Date: Wed, 20 Nov 2019 03:18:42 +0000
Message-ID: <71208.rc348275003@nixpkgs.nixlore.dev>
In-Reply-To: <71208.rc348246386@nixpkgs.nixlore.dev>
References: <71208@nixpkgs.nixlore.dev> <71208.rc348246386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71208#discussion_r348275003
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/modem-manager/default.nix b/pkgs/tools/networking/modem-manager/default.nix
> @@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
>      "--localstatedir=/var"
>      "--with-systemd-suspend-resume"
>      "--with-systemd-journal"
> +    "--with-polkit=permissive"

I thought permissive made the most sense with what this PR does.
Other distros that did this included Arch Linux and Void Linux.
