From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/unit: update service configuration and update unit to 1.17
Date: Tue, 14 Apr 2020 13:59:50 +0000
Message-ID: <85225.rc408158845@nixpkgs.nixlore.dev>
In-Reply-To: <85225.rc408133534@nixpkgs.nixlore.dev>
References: <85225@nixpkgs.nixlore.dev> <85225.rc408133534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85225#discussion_r408158845
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
> @@ -35,6 +35,14 @@ in {
>          default = "/var/log/unit";
>          description = "Unit log directory.";
>        };
> +      sandboxWriteDirs = mkOption {

I also disagree with that option. It seems frivolous at best, in my opinion. We're simply copying verbatim existing options. Again, just my opinion. Others are free to disagree :man_shrugging:
