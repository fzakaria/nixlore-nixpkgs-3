From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add a few knobs and make config YAML
Date: Sun, 22 Apr 2018 02:53:37 +0000
Message-ID: <39304.rc183224055@nixpkgs.nixlore.dev>
In-Reply-To: <39304.rc183219104@nixpkgs.nixlore.dev>
References: <39304@nixpkgs.nixlore.dev> <39304.rc183219104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39304#discussion_r183224055
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -38,6 +38,11 @@ let
>      then (cfg.package.override { inherit extraComponents; })
>      else cfg.package;
>  
> +  defaultConfig = {
> +    homeassistant.time_zone = config.time.timeZone;
> +    http.server_port = (toString cfg.port);

I've added ```applyDefaultConfiguration```.
