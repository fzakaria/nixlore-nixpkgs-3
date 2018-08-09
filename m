From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] skypeforlinux: Add GSettings schemas
Date: Thu, 09 Aug 2018 14:42:51 +0000
Message-ID: <44652.rc208956561@nixpkgs.nixlore.dev>
In-Reply-To: <44652.patch.cd541bd929b6@nixpkgs.nixlore.dev>
References: <44652@nixpkgs.nixlore.dev> <44652.patch.cd541bd929b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44652#discussion_r208956561
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
> @@ -68,6 +68,8 @@ in stdenv.mkDerivation {
>  
>    inherit src;
>  
> +  nativeBuildInputs = [ gtk3 wrapGAppsHook ];

Actually, `gtk3` should not be needed.
