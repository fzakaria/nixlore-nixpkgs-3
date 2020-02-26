From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: fix directory creation
Date: Wed, 26 Feb 2020 18:10:05 +0000
Message-ID: <81104.rc384670712@nixpkgs.nixlore.dev>
In-Reply-To: <81104.rc384447015@nixpkgs.nixlore.dev>
References: <81104@nixpkgs.nixlore.dev> <81104.rc384447015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81104#discussion_r384670712
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -110,6 +104,13 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +    systemd.tmpfiles.rules = [
> +      "d '${homeDir}' 0775 transmission transmission - -"

(this has been fixed :+1:)
