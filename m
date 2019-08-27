From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-shadowsocks2: init at 0.0.11
Date: Tue, 27 Aug 2019 08:23:09 +0000
Message-ID: <67516.rc317952491@nixpkgs.nixlore.dev>
In-Reply-To: <67516.patch.7f9767954bf7@nixpkgs.nixlore.dev>
References: <67516@nixpkgs.nixlore.dev> <67516.patch.7f9767954bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67516#discussion_r317952491
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-shadowsocks2.nix b/nixos/modules/services/networking/go-shadowsocks2.nix
> @@ -0,0 +1,29 @@
> [...]
> +  cfg = config.services.go-shadowsocks2.server;
> +in {
> +  options.services.go-shadowsocks2.server = {
> +    enable = mkEnableOption "go-shadowsocks2 server";
> +
> +    listenAddress = mkOption {
> +      type = types.str;
> +      description = "Server listen address or URL";

No default?
