From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Tuptime: Init Package, Module and Test
Date: Tue, 24 Mar 2020 21:22:11 +0000
Message-ID: <83301.rc397469020@nixpkgs.nixlore.dev>
In-Reply-To: <83301.rc397378230@nixpkgs.nixlore.dev>
References: <83301@nixpkgs.nixlore.dev> <83301.rc397378230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83301#discussion_r397469020
X-GitHub-Login: aanderse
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

You're looking for `serviceConfig.StateDirectory`.
