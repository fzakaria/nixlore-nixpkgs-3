From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-fan: init at 0.0.6
Date: Thu, 27 Feb 2020 20:29:44 +0000
Message-ID: <78474.rc385354251@nixpkgs.nixlore.dev>
In-Reply-To: <78474.patch.1c789b1c29bc@nixpkgs.nixlore.dev>
References: <78474@nixpkgs.nixlore.dev> <78474.patch.1c789b1c29bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78474#discussion_r385354251
X-GitHub-Login: jonringer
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

is this the right location?
```
no config found, creating one in /etc/amdgpu-fan.yml
Traceback (most recent call last):
  File "/nix/store/c3vq1vdl7psic05vrb1dv0q39spkc6fg-python3.7-amdgpu-fan-0.0.6/bin/.amdgpu-fan-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/c3vq1vdl7psic05vrb1dv0q39spkc6fg-python3.7-amdgpu-fan-0.0.6/lib/python3.7/site-packages/amdgpu_fan/controller.py", line 72, in main
    with open(CONFIG_LOCATIONS[-1], 'w') as f:
PermissionError: [Errno 13] Permission denied: '/etc/amdgpu-fan.yml'
```
