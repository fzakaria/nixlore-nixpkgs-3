From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tedicross: init at 0.8.7
Date: Tue, 23 Apr 2019 19:18:12 +0000
Message-ID: <58096.rc277832525@nixpkgs.nixlore.dev>
In-Reply-To: <58096.rc277805357@nixpkgs.nixlore.dev>
References: <58096@nixpkgs.nixlore.dev> <58096.rc277805357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58096#discussion_r277832525
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tedicross.nix b/nixos/modules/services/networking/tedicross.nix
> @@ -0,0 +1,99 @@
> [...]
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${pkgs.nodePackages.tedicross}/bin/tedicross --config='${configYAML}' --data-dir='${dataDir}'";
> +        Restart = "always";
> +        DynamicUser = true;
> +        StateDirectory = builtins.baseNameOf dataDir;

Amended.
