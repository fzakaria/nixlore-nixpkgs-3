From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xandikos: add tests and module
Date: Tue, 07 Jan 2020 03:18:20 +0000
Message-ID: <76178.rc363577040@nixpkgs.nixlore.dev>
In-Reply-To: <76178.rc360735213@nixpkgs.nixlore.dev>
References: <76178@nixpkgs.nixlore.dev> <76178.rc360735213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76178#discussion_r363577040
X-GitHub-Login: infinisil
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

Yeah this doesn't work like this. Imo the `cfg.directory` option should be removed.
