From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Tue, 30 Jun 2020 08:41:23 +0000
Message-ID: <50891.rc447514617@nixpkgs.nixlore.dev>
In-Reply-To: <50891.rc447388893@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev> <50891.rc447388893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#discussion_r447514617
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinydns.nix b/nixos/modules/services/networking/tinydns.nix
> @@ -1,55 +1,279 @@
> [...]
> +        UID = "${toString config.users.users.tinydns.uid}";
> +        GID = "${toString config.users.groups.tinydns.gid}";
> +      };
> +      serviceConfig = {
> +        StandardInput = "socket";
> +        StandardError = "journal";
> +        ExecStart = "${getBin pkgs.djbdns}/bin/axfrdns";
> +        LimitDATA = mkDefault "15000000";

Security, see above.
