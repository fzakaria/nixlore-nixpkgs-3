From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a containerd module
Date: Sun, 11 Mar 2018 14:29:13 +0000
Message-ID: <34402.rc173656607@nixpkgs.nixlore.dev>
In-Reply-To: <34402.rc173549234@nixpkgs.nixlore.dev>
References: <34402@nixpkgs.nixlore.dev> <34402.rc173549234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34402#discussion_r173656607
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containerd.nix b/nixos/modules/virtualisation/containerd.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  config = mkIf cfg.enable (mkMerge [{
> +      environment.systemPackages = [ cfg.containerd ];
> +      systemd.packages = [ cfg.containerd ];
> +
> +      systemd.services.containerd = {
> +        wantedBy = [ "multi-user.target" ];
> +        environment = proxy_env;

Oups, it's not supposed to be there ... :sweat:
