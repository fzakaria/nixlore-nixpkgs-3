From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add spruned application and nixos module
Date: Thu, 15 Nov 2018 12:04:22 +0000
Message-ID: <50382.rc233816530@nixpkgs.nixlore.dev>
In-Reply-To: <50382.patch.8311ab29521c@nixpkgs.nixlore.dev>
References: <50382@nixpkgs.nixlore.dev> <50382.patch.8311ab29521c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50382#discussion_r233816530
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/spruned.nix b/nixos/modules/services/networking/spruned.nix
> @@ -0,0 +1,60 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +
> +      # needs ping
> +      path = [ pkgs.iputils ];
> +
> +      serviceConfig = {
> +        Restart = "on-abort";
> +        ExecStart = "${pkgs.spruned}/bin/spruned ${cliArgs}";

Like this, the service runs as root. Try using the `DynamicUser` and `StateDirectory` systemd settings (`man systemd.exec`) to prevent that.
