From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Thu, 31 May 2018 05:59:24 +0000
Message-ID: <41261.rc191995944@nixpkgs.nixlore.dev>
In-Reply-To: <41261.rc191991033@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev> <41261.rc191991033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#discussion_r191995944
X-GitHub-Login: teto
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

I wonder. I could write a wrapper for the official "mn" script but what about user scripts ? users would need to add these tools (iperf & co) themselves to PATH. People using mininet are likely to either use it in a VM or playing with iperf either way.
