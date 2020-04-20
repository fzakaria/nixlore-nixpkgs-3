From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: set a CacheDir in the systemd unit.
Date: Mon, 20 Apr 2020 15:12:38 +0000
Message-ID: <85598.rc411459242@nixpkgs.nixlore.dev>
In-Reply-To: <85598.patch.cee5ddbb2846@nixpkgs.nixlore.dev>
References: <85598@nixpkgs.nixlore.dev> <85598.patch.cee5ddbb2846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85598#discussion_r411459242
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -39,6 +39,9 @@ in {
>          StateDirectory = "tailscale";
>          StateDirectoryMode = 700;
>  
> +        CacheDirectory = "tailscale";
> +        CacheDirectoryMode = 700;

Upstream sets this to 0750:

https://github.com/tailscale/tailscale/commit/362d6af4e235396bd555b9175c7426063ee50404#diff-6b3b7b8c67cf3362b5c4f99a65f158ccR20
