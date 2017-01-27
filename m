From: "dancek" <dancek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] illum: init at 0.4
Date: Fri, 27 Jan 2017 07:49:39 +0000
Message-ID: <22175.rc98156274@nixpkgs.nixlore.dev>
In-Reply-To: <22175.rc98112720@nixpkgs.nixlore.dev>
References: <22175@nixpkgs.nixlore.dev> <22175.rc98112720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22175#discussion_r98156274
X-GitHub-Login: dancek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/illum.nix b/nixos/modules/services/hardware/illum.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +    };
> +
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.systemPackages = [ pkgs.illum ];

I thought that's needed to mark the dependency on the `illum` package.

There's no need to map keys or anything like that. Illum just works, but there will probably be some configurable options in the future.
