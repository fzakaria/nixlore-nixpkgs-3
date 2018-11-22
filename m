From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 2.3.3 -> 2.5.0
Date: Thu, 22 Nov 2018 10:28:27 +0000
Message-ID: <50463.rc235673300@nixpkgs.nixlore.dev>
In-Reply-To: <50463.rc235629437@nixpkgs.nixlore.dev>
References: <50463@nixpkgs.nixlore.dev> <50463.rc235629437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50463#discussion_r235673300
X-GitHub-Login: Ma27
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

I considered an altered derivation name to be sufficient, so whenever you rebuild, you'll see that. The description (I'm assuming you're talking about it) is mainly used for package searches and when Hydr displays a hydra jobset, where the derivation name should be listed as well.
