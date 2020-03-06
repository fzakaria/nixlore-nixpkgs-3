From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-fan: init at 0.0.6
Date: Fri, 06 Mar 2020 14:41:23 +0000
Message-ID: <78474.rc388940217@nixpkgs.nixlore.dev>
In-Reply-To: <78474.patch.1c789b1c29bc@nixpkgs.nixlore.dev>
References: <78474@nixpkgs.nixlore.dev> <78474.patch.1c789b1c29bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78474#discussion_r388940217
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu-fan.nix b/nixos/modules/services/hardware/amdgpu-fan.nix
> @@ -0,0 +1,73 @@
> [...]
> +  config = mkIf cfg.enable {
> +
> +    environment.systemPackages = [ pkg ];
> +    environment.etc."amdgpu-fan.yml".source = amdgpuFanConfigFile;
> +
> +    systemd.services.amdgpu-fan =  {
> +      description = "amdgpu fan controller";
> +      wantedBy = [ "default.target" ];

I'm not sure if `default.target` really works, did you test this? Does it start the service on bootup and `nixos-rebuild switch`es?
