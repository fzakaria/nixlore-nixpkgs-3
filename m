From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Thu, 31 May 2018 07:13:57 +0000
Message-ID: <41261.rc192007260@nixpkgs.nixlore.dev>
In-Reply-To: <41261.rc191991033@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev> <41261.rc191991033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#discussion_r192007260
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mininet.nix b/nixos/modules/programs/mininet.nix
> @@ -0,0 +1,33 @@
> [...]
> +      Whether to enable mininet.
> +    '';
> +
> +  config = mkIf cfg.enable {
> +
> +    virtualisation.vswitch.enable = true;
> +
> +    environment.systemPackages = with pkgs; [

Didn't they first attach to network namespaces with a certain command, then the PATH would be inherited in this environment, no? It has been a while since I used it.
