From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Fri, 16 Nov 2018 08:37:51 +0000
Message-ID: <41261.rc234124719@nixpkgs.nixlore.dev>
In-Reply-To: <41261.patch.612551e1746e@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev> <41261.patch.612551e1746e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#discussion_r234124719
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mininet.nix b/nixos/modules/programs/mininet.nix
> @@ -0,0 +1,43 @@
> [...]
> +      # so we wrap it here instead
> +      makeWrapper ${pkgs.telnet}/bin/telnet $out/bin/telnet
> +    '';
> +in
> +{
> +  options.programs.mininet.enable = mkEnableOption ''
> +    Whether to enable mininet. To be able to use it, add the user to the group
> +    "mininet"

Is it possible that you miss a setgid binary somewhere? Otherwise I don't see why we need a mininet group.
