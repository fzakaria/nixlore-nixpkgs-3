From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xandikos: add tests and module
Date: Sun, 22 Dec 2019 23:20:31 +0000
Message-ID: <76178.rc360735213@nixpkgs.nixlore.dev>
In-Reply-To: <76178.patch.c9ca370e327c@nixpkgs.nixlore.dev>
References: <76178@nixpkgs.nixlore.dev> <76178.patch.c9ca370e327c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76178#discussion_r360735213
X-GitHub-Login: Ma27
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

As this (AFAIK) lives in `/var/lib`: shouldn't this somehow depend on `cfg.directory`? (e.g. using `baseNameOf cfg.directory`)
