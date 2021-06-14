From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add support for burp client/server services
Date: Mon, 14 Jun 2021 12:56:30 +0000
Message-ID: <48762.rc650922064@nixpkgs.nixlore.dev>
In-Reply-To: <48762.rc650904534@nixpkgs.nixlore.dev>
References: <48762@nixpkgs.nixlore.dev> <48762.rc650904534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48762#discussion_r650922064
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/burp.nix b/nixos/modules/services/backup/burp.nix
> @@ -0,0 +1,451 @@
> [...]
> +
> +in {
> +  options = {
> +    services.burp.client = {
> +      enable = mkEnableOption "BURP client";
> +
> +      frequency = mkOption {
> +        type = types.str;

This translates to [systemd OnCalendar time specifications](https://www.freedesktop.org/software/systemd/man/systemd.time.html). A enum may restrict more than desired.
