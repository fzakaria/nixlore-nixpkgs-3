From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gollum service: init
Date: Sun, 17 Sep 2017 11:08:49 +0000
Message-ID: <29476.rc139307812@nixpkgs.nixlore.dev>
In-Reply-To: <29476.rc139307745@nixpkgs.nixlore.dev>
References: <29476@nixpkgs.nixlore.dev> <29476.rc139307745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29476#discussion_r139307812
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gollum.nix b/nixos/modules/services/misc/gollum.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +    users.users.gollum = {
> +      group = config.users.users.gollum.name;
> +      description = "Gollum user";
> +      createHome = false;
> +    };
> +
> +    users.groups.gollum.name = config.users.users.gollum.name;

Ah nice. Added this (untested as it is trivial).
