From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 3proxy: init at 0.8.13
Date: Mon, 11 Nov 2019 14:06:04 +0000
Message-ID: <67507.rc344725357@nixpkgs.nixlore.dev>
In-Reply-To: <67507.patch.823d6698bb18@nixpkgs.nixlore.dev>
References: <67507@nixpkgs.nixlore.dev> <67507.patch.823d6698bb18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67507#discussion_r344725357
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/3proxy.nix b/nixos/modules/services/networking/3proxy.nix
> @@ -0,0 +1,427 @@
> [...]
> +      description = "Tiny free proxy server";
> +      documentation = [ "https://github.com/z3APA3A/3proxy/wiki" ];
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        DynamicUser = true;
> +        StateDirectory = "3proxy";
> +        ExecStart = "${pkg}/bin/3proxy ${configFile}";

Done.
