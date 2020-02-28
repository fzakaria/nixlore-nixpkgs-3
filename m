From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-fan: init at 0.0.6
Date: Fri, 28 Feb 2020 08:53:58 +0000
Message-ID: <78474.rc385574207@nixpkgs.nixlore.dev>
In-Reply-To: <78474.rc385354251@nixpkgs.nixlore.dev>
References: <78474@nixpkgs.nixlore.dev> <78474.rc385354251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78474#discussion_r385574207
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu-fan.nix b/nixos/modules/services/hardware/amdgpu-fan.nix
> @@ -0,0 +1,73 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.systemPackages = [ pkg ];
> +    environment.etc.amdgpuFanConfigFile.source = amdgpuFanConfigFile;

oh - I reused the variable (amdgpuFanConfigFile) instead of the file name
