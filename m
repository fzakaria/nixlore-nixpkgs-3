From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: fix bug causing config file not to be written (including `http.server_port`)
Date: Tue, 22 Dec 2020 21:18:35 +0000
Message-ID: <82480.rc547511937@nixpkgs.nixlore.dev>
In-Reply-To: <82480.rc544617547@nixpkgs.nixlore.dev>
References: <82480@nixpkgs.nixlore.dev> <82480.rc544617547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82480#discussion_r547511937
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -225,7 +228,7 @@ in {
>      systemd.services.home-assistant = {
>        description = "Home Assistant";
>        after = [ "network.target" ];
> -      preStart = optionalString (cfg.config != null) (if cfg.configWritable then ''

Yeah but I believe `frontend` missing was also causing issues. It's been quite a while though and it's not that fresh anymore. I'll have to spend some time going through and running it in various situations.
