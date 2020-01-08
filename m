From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xandikos: add tests and module
Date: Wed, 08 Jan 2020 23:36:09 +0000
Message-ID: <76178.rc364496855@nixpkgs.nixlore.dev>
In-Reply-To: <76178.rc360735213@nixpkgs.nixlore.dev>
References: <76178@nixpkgs.nixlore.dev> <76178.rc360735213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76178#discussion_r364496855
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xandikos.nix b/nixos/modules/services/networking/xandikos.nix
> @@ -0,0 +1,94 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        User = "xandikos";
> +        Group = "xandikos";
> +        DynamicUser = "yes";
> +        RuntimeDirectory = "xandikos";
> +        StateDirectory = "xandikos";

I've dropped cfg.directory and hard coded path.
