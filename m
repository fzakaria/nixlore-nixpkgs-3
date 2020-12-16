From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: fix bug causing config file not to be written (including `http.server_port`)
Date: Wed, 16 Dec 2020 20:57:04 +0000
Message-ID: <82480.rc544617547@nixpkgs.nixlore.dev>
In-Reply-To: <82480.patch.e3a1dfb79054@nixpkgs.nixlore.dev>
References: <82480@nixpkgs.nixlore.dev> <82480.patch.e3a1dfb79054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82480#discussion_r544617547
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -225,7 +228,7 @@ in {
>      systemd.services.home-assistant = {
>        description = "Home Assistant";
>        after = [ "network.target" ];
> -      preStart = optionalString (cfg.config != null) (if cfg.configWritable then ''

So the actual bug fix is this line?
