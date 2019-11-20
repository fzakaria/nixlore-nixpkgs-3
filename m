From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: use modify_system=true
Date: Wed, 20 Nov 2019 00:57:12 +0000
Message-ID: <71208.rc348245538@nixpkgs.nixlore.dev>
In-Reply-To: <71208.patch.b7095ee26add@nixpkgs.nixlore.dev>
References: <71208@nixpkgs.nixlore.dev> <71208.patch.b7095ee26add@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71208#discussion_r348245538
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
> @@ -48,6 +48,8 @@ in stdenv.mkDerivation rec {
>      "-Dqt=false"
>      # Allow using iwd when configured to do so
>      "-Diwd=true"
> +    # Allow users to modify system connections
> +    "-Dmodify_system=true"

Seeing that Fedora [does this as well](https://src.fedoraproject.org/rpms/NetworkManager/blob/6fd65f9fd50971e0944fc2980058cc7d6931500e/f/NetworkManager.spec#_510) makes me a bit less worried. I thought they were using a polkit file too.
