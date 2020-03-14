From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: init at 0.96-33
Date: Sat, 14 Mar 2020 21:40:54 +0000
Message-ID: <82537.rc392621521@nixpkgs.nixlore.dev>
In-Reply-To: <82537.rc392561299@nixpkgs.nixlore.dev>
References: <82537@nixpkgs.nixlore.dev> <82537.rc392561299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82537#discussion_r392621521
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -0,0 +1,59 @@
> [...]
> +          ${optionalString (cfg.port != null) "--port ${toString cfg.port}"}
> +        '';
> +
> +        RuntimeDirectory = "tailscale";
> +        RuntimeDirectoryMode = 755;
> +
> +        StateDirectory = "tailscale";
> +        StateDirectoryMode = 750;

Hmm, good question. There's no specific reason that I set 0750 instead of 0700, it's what my fingers picked when I wrote the upstream service. "not world readable" is the important part, so I didn't think much about the group permissions.

0700 should work fine as well, we should do that. I'll adjust the upstream service to match.
