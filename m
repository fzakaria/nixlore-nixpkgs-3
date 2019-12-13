From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.imwheel: add module
Date: Fri, 13 Dec 2019 13:31:42 +0000
Message-ID: <71052.rc357645441@nixpkgs.nixlore.dev>
In-Reply-To: <71052.patch.7406c0af9820@nixpkgs.nixlore.dev>
References: <71052@nixpkgs.nixlore.dev> <71052.patch.7406c0af9820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71052#discussion_r357645441
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/imwheel.nix b/nixos/modules/services/x11/imwheel.nix
> @@ -0,0 +1,68 @@
> [...]
> +            (rule: conf: "\"${rule}\"\n${conf}") cfg.rules
> +          ));
> +
> +      systemd.user.services.imwheel = {
> +        description = "imwheel service";
> +        wantedBy = [ "graphical-session.target" ];
> +        partOf = [ "graphical-session.target" ];
> +        serviceConfig = with lib; {

Just a small thing: You already `with lib;`'d above, so this isn't needed again here
