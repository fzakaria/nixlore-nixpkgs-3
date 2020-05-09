From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Sat, 09 May 2020 11:29:37 +0000
Message-ID: <87369.rc422485260@nixpkgs.nixlore.dev>
In-Reply-To: <87369.patch.05f74fb5d57b@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev> <87369.patch.05f74fb5d57b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#discussion_r422485260
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/urserver.nix b/nixos/modules/services/x11/urserver.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.systemPackages = [ pkgs.urserver ];
> +
> +    systemd.services.urserver = {

Is running this services as `root` a hard requirement?
