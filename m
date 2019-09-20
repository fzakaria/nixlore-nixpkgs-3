From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-shadowsocks2: init at 0.0.11
Date: Fri, 20 Sep 2019 21:18:14 +0000
Message-ID: <67516.rc326806490@nixpkgs.nixlore.dev>
In-Reply-To: <67516.patch.7f9767954bf7@nixpkgs.nixlore.dev>
References: <67516@nixpkgs.nixlore.dev> <67516.patch.7f9767954bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67516#discussion_r326806490
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-shadowsocks2.nix b/nixos/modules/services/networking/go-shadowsocks2.nix
> @@ -0,0 +1,26 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.go-shadowsocks2-server = {
> +      description = "go-shadowsocks2 server";
> +
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig.ExecStart = "${pkgs.go-shadowsocks2}/bin/go-shadowsocks2 -s '${cfg.listenAddress}'";

Try using `DynamicUser`. How it is now this is running as `root`, which is no good
