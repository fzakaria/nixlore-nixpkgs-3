From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Sat, 09 May 2020 12:10:41 +0000
Message-ID: <87369.rc422488228@nixpkgs.nixlore.dev>
In-Reply-To: <87369.rc422485260@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev> <87369.rc422485260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#discussion_r422488228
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

Maybe `udev` rules, or some `systemd` configuration can make this possible.

Another option, if this application doesn't make sense to run as a desktop user, might be `DynamicUser`.

Without knowing details of the software it is hard to know what the best solution is, so take these suggestions as just that: suggestions.
