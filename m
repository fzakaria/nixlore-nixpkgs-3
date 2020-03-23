From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Mon, 23 Mar 2020 21:35:36 +0000
Message-ID: <78810.rc396771116@nixpkgs.nixlore.dev>
In-Reply-To: <78810.patch.32bf8d41ec7d@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev> <78810.patch.32bf8d41ec7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#discussion_r396771116
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -0,0 +1,541 @@
> [...]
> +        '';
> +        default = "/var/lib/mastodon/secrets/vapid-public-key";
> +        type = lib.types.str;
> +      };
> +
> +      localDomain = lib.mkOption {
> +        description = "The domain serving your Mastodon instance.";
> +        default = "social.example.org";

This should be `example = "social.example.org";` imho. I see no reason to have an default domain here.
