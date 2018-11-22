From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 2.3.3 -> 2.5.0
Date: Thu, 22 Nov 2018 07:59:28 +0000
Message-ID: <50463.rc235628940@nixpkgs.nixlore.dev>
In-Reply-To: <50463.patch.adfaec8783ea@nixpkgs.nixlore.dev>
References: <50463@nixpkgs.nixlore.dev> <50463.patch.adfaec8783ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50463#discussion_r235628940
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/wrapper.nix b/pkgs/applications/networking/nextcloud-client/wrapper.nix
> @@ -0,0 +1,14 @@
> +{ lib, nextcloud-client, makeWrapper, symlinkJoin, withGnomeKeyring ? false, libgnome-keyring }:
> +
> +if (!withGnomeKeyring) then nextcloud-client else symlinkJoin {
> +  name = "${nextcloud-client.name}-with-gnome-keyring";
> +  paths = [ nextcloud-client ];
> +  nativeBuildInputs= [ makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
