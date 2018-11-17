From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing-relay module: init
Date: Sat, 17 Nov 2018 15:13:49 +0000
Message-ID: <50499.rc234411257@nixpkgs.nixlore.dev>
In-Reply-To: <50499.rc234410769@nixpkgs.nixlore.dev>
References: <50499@nixpkgs.nixlore.dev> <50499.rc234410769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50499#discussion_r234411257
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
> @@ -0,0 +1,122 @@
> [...]
> +      default = 22070;
> +      description = ''
> +        Port to listen on for serving the relay status API.
> +      '';
> +    };
> +
> +    openFirewall = mkOption {
> +      type = types.bool;

I'm fine with dropping it -- I think it's nicer UX from a user's perspective (having to care about which ports specifically should be opened is imo a leaky abstraction), but it's not so much of an improvement that I'll spend time arguing for it :)
