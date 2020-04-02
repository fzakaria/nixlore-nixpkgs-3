From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Tuptime: Init Package, Module and Test
Date: Thu, 02 Apr 2020 14:11:35 +0000
Message-ID: <83301.rc402344235@nixpkgs.nixlore.dev>
In-Reply-To: <83301.rc402300236@nixpkgs.nixlore.dev>
References: <83301@nixpkgs.nixlore.dev> <83301.rc402300236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83301#discussion_r402344235
X-GitHub-Login: evils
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

i didn't think to check
`systemd.special(7)` indicates this should be `After`, not `Wants`
corrected now
