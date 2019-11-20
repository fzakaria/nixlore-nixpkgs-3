From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: use modify_system=true
Date: Wed, 20 Nov 2019 01:00:41 +0000
Message-ID: <71208.rc348246386@nixpkgs.nixlore.dev>
In-Reply-To: <71208.patch.45bd404036df@nixpkgs.nixlore.dev>
References: <71208@nixpkgs.nixlore.dev> <71208.patch.45bd404036df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71208#discussion_r348246386
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/modem-manager/default.nix b/pkgs/tools/networking/modem-manager/default.nix
> @@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
>      "--localstatedir=/var"
>      "--with-systemd-suspend-resume"
>      "--with-systemd-journal"
> +    "--with-polkit=permissive"

I am still not sure this is best practice. Though Fedora [disables it completely](https://src.fedoraproject.org/rpms/ModemManager/blob/64f08c48384af5be55b8f9d668ca03613ced3780/f/ModemManager.spec#_106).
