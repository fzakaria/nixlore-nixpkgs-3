From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-shadowsocks2: init at 0.0.11
Date: Wed, 28 Aug 2019 11:56:49 +0000
Message-ID: <67516.rc318538516@nixpkgs.nixlore.dev>
In-Reply-To: <67516.rc317952419@nixpkgs.nixlore.dev>
References: <67516@nixpkgs.nixlore.dev> <67516.rc317952419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67516#discussion_r318538516
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-shadowsocks2.nix b/nixos/modules/services/networking/go-shadowsocks2.nix
> @@ -0,0 +1,29 @@
> [...]
> +      description = "go-shadowsocks2 server";
> +
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${pkgs.go-shadowsocks2}/bin/go-shadowsocks2 -s '${cfg.listenAddress}'";
> +        Type = "simple";

You are totally right. Thanks.
