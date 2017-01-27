From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] illum: init at 0.4
Date: Fri, 27 Jan 2017 10:43:10 +0000
Message-ID: <22175.rc98179388@nixpkgs.nixlore.dev>
In-Reply-To: <22175.rc98112720@nixpkgs.nixlore.dev>
References: <22175@nixpkgs.nixlore.dev> <22175.rc98112720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22175#discussion_r98179388
X-GitHub-Login: globin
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

No the `serviceConfig.ExecStart = "${pkgs.illum}/bin/illum-d";` is enough for that, this would just add the binaries to the path for all users.
