From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Tuptime: Init Package, Module and Test
Date: Thu, 02 Apr 2020 13:11:08 +0000
Message-ID: <83301.rc402300236@nixpkgs.nixlore.dev>
In-Reply-To: <83301.patch.b29d48acfb9d@nixpkgs.nixlore.dev>
References: <83301@nixpkgs.nixlore.dev> <83301.patch.b29d48acfb9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83301#discussion_r402300236
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/tuptime.nix b/nixos/modules/services/monitoring/tuptime.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +    systemd = {
> +      services = {
> +
> +        tuptime = {
> +          description = "the total uptime service";
> +          documentation = [ "man:tuptime(1)" ];
> +          wants = [ "time-sync.target" ];

This target doesn't exist yet. What is it used for?
