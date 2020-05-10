From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Sun, 10 May 2020 13:27:50 +0000
Message-ID: <87369.rc422645671@nixpkgs.nixlore.dev>
In-Reply-To: <87369.rc422485260@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev> <87369.rc422485260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#discussion_r422645671
X-GitHub-Login: SFrijters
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

I went back to basics and looked at the logs again and I found that actually the server tries to use X11 methods first, and only wants uinput as a fallback. I've modified to package part to take the required buildInputs and runtime LD_LIBRARY_PATH so that it finds everything it needs without needing to run with elevated permissions.
