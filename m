From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: use service files from upstream when possible
Date: Mon, 26 Sep 2016 09:56:57 +0000
Message-ID: <18973.rc80442568@nixpkgs.nixlore.dev>
In-Reply-To: <18973.patch.4fe5d061a06c@nixpkgs.nixlore.dev>
References: <18973@nixpkgs.nixlore.dev> <18973.patch.4fe5d061a06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18973#discussion_r80442568
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -117,6 +115,14 @@ in
>  
>    config = mkIf cfg.enable {
>  
> +    networking.firewall = {

I would prefer not to do that, because I run Syncthing on non-default ports and port configuration is possible only via the web interface.
