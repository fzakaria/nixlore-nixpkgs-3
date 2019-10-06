From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-shadowsocks2: init at 0.0.11
Date: Sun, 06 Oct 2019 09:20:14 +0000
Message-ID: <67516.rc331778979@nixpkgs.nixlore.dev>
In-Reply-To: <67516.rc317952491@nixpkgs.nixlore.dev>
References: <67516@nixpkgs.nixlore.dev> <67516.rc317952491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67516#discussion_r331778979
X-GitHub-Login: oxzi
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

I added an example based on the project's readme. However, there is no sane default for this field.
