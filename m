From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 2.3.3 -> 2.5.0
Date: Thu, 22 Nov 2018 08:01:39 +0000
Message-ID: <50463.rc235629437@nixpkgs.nixlore.dev>
In-Reply-To: <50463.patch.adfaec8783ea@nixpkgs.nixlore.dev>
References: <50463@nixpkgs.nixlore.dev> <50463.patch.adfaec8783ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50463#discussion_r235629437
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/wrapper.nix b/pkgs/applications/networking/nextcloud-client/wrapper.nix
> @@ -0,0 +1,14 @@
> [...]
> +  nativeBuildInputs= [ makeWrapper ];
> +
> +  postBuild = ''
> +    wrapProgram "$out/bin/nextcloud" \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libgnome-keyring ]}
> +  '';
> +
> +  inherit (nextcloud-client) meta;

Shouldn't this meta be different to explicitly say that it has gnome-keyring support?
