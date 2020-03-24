From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Tuptime: Init Package, Module and Test
Date: Tue, 24 Mar 2020 18:37:19 +0000
Message-ID: <83301.rc397378230@nixpkgs.nixlore.dev>
In-Reply-To: <83301.patch.b29d48acfb9d@nixpkgs.nixlore.dev>
References: <83301@nixpkgs.nixlore.dev> <83301.patch.b29d48acfb9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83301#discussion_r397378230
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/tuptime.nix b/nixos/modules/services/monitoring/tuptime.nix
> @@ -0,0 +1,84 @@
> [...]
> +      services = {
> +
> +        tuptime = {
> +          description = "the total uptime service";
> +          documentation = [ "man:tuptime(1)" ];
> +          wants = [ "time-sync.target" ];
> +          wantedBy = [ "multi-user.target" ];
> +          preStart = "chmod 755 /var/lib/tuptime";

Perhaps this (`preStart`) should be a `mkdir -p -m 755` in a wrapper for the executable instead?
