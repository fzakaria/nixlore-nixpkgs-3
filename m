From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinc service: init
Date: Sun, 20 Nov 2016 02:46:38 +0000
Message-ID: <20429.rc88792451@nixpkgs.nixlore.dev>
In-Reply-To: <20429.rc88769672@nixpkgs.nixlore.dev>
References: <20429@nixpkgs.nixlore.dev> <20429.rc88769672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20429#discussion_r88792451
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/boinc/client.nix b/nixos/modules/services/computing/boinc/client.nix
> @@ -0,0 +1,84 @@
> +{config, lib, pkgs, ...}:
> +
> +with lib;
> +
> +let
> +  cfg = config.services.boinc;
> +  allowRemoteGuiRpcFlag = if cfg.allowRemoteGuiRpc then "--allow_remote_gui_rpc" else "";

Thanks, didn't know this existed.
