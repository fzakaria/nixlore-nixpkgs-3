From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] skypeforlinux: Add GSettings schemas
Date: Sun, 12 Aug 2018 09:37:50 +0000
Message-ID: <44652.rc209449227@nixpkgs.nixlore.dev>
In-Reply-To: <44652.patch.cd541bd929b6@nixpkgs.nixlore.dev>
References: <44652@nixpkgs.nixlore.dev> <44652.patch.cd541bd929b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44652#discussion_r209449227
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
> @@ -68,7 +68,9 @@ in stdenv.mkDerivation {
>  
>    inherit src;
>  
> -  buildInputs = [ dpkg makeWrapper ];
> +  nativeBuildInputs = [ wrapGAppsHook ];
> +
> +  buildInputs = [ dpkg gtk3 makeWrapper ];

Alright, you do not need `gtk3` but `glib`’s setup hooks. Could you add it to `nativeBuildInputs` with a comment “for setup hook populating `GSETTINGS_SCHEMAS_PATH`”?
