From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/redis: unbreak module, add test
Date: Sun, 01 Sep 2019 06:56:07 +0000
Message-ID: <67845.rc319745840@nixpkgs.nixlore.dev>
In-Reply-To: <67845.patch.ff2fd6c4e572@nixpkgs.nixlore.dev>
References: <67845@nixpkgs.nixlore.dev> <67845.patch.ff2fd6c4e572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67845#discussion_r319745840
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -8,7 +8,6 @@ let
>    condOption = name: value: if value != null then "${name} ${toString value}" else "";
>  
>    redisConfig = pkgs.writeText "redis.conf" ''
> -    pidfile ${cfg.pidFile}

Where will Redis write the PID file once this statement is removed?
