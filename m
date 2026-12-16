From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: implement the (re)mount logic in rust in nixos-init and improve mutable state behaviour
Date: Wed, 16 Dec 2026 11:33:37 +0000
Message-ID: <533343.rc4945132372@nixpkgs.nixlore.dev>
In-Reply-To: <533343.patch.b18381914b13@nixpkgs.nixlore.dev>
References: <533343@nixpkgs.nixlore.dev> <533343.patch.b18381914b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533343#discussion_r4945132372
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/src/config.rs b/pkgs/by-name/ni/nixos-init/src/config.rs
> @@ -14,6 +14,8 @@ pub struct Config {
>      pub sh_binary: Option<String>,
>      pub etc_basedir: Option<String>,
>      pub etc_metadata_image: Option<String>,
> +    #[serde(default)]
> +    pub etc_overlay_mutable: bool,

nitpick: Default is false, but NixOS module default is true I believe.
