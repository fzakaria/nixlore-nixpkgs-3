From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a containerd module
Date: Fri, 09 Mar 2018 19:44:18 +0000
Message-ID: <34402.rc173549234@nixpkgs.nixlore.dev>
In-Reply-To: <34402.patch.b7796abe288d@nixpkgs.nixlore.dev>
References: <34402@nixpkgs.nixlore.dev> <34402.patch.b7796abe288d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34402#discussion_r173549234
X-GitHub-Login: Mic92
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

Where is this option defined?
