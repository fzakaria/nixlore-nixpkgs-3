From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastrpc: init at 1.0.10
Date: Sat, 02 Jan 2027 02:48:42 +0000
Message-ID: <595228.c8297163924@nixpkgs.nixlore.dev>
In-Reply-To: <595228@nixpkgs.nixlore.dev>
References: <595228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228#issuecomment-8297163924
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @birkskyum hi again, I implemented the cleanest and generic nixos module for fastrpc https://github.com/dmfrpro/glymur-hardware/blob/main/modules/fastrpc.nix
> 
> It accounts for:
> 
> 1. automatic deviceTree parsing even when we don't set hardware.deviceTree.name (in the future with automatic DTB discovery)
> 2. Generated schema for all domains including legacy ones
> 3. Solved DSP libs issue - we can pass path to libs instead, keeping flexibility (for example qcom-va-driver can pass own DSP libs)
> 
> Feel free to kang byte-to-byte my code ignoring REUSE header at all, but please keep `meta.maintainers` with both you and me in nixos module. `withHardwareTests` (in fastrpc package) is optional and can be ignored
> 
> And then I'll approve and we continue with requesting approvals from guys with write-access

Schema is:

```nix
{ pkgs, ... }:
let
  socPackage = pkgs.zenbook-ux3607oa-soc-package-unpacked;
in
{
  services.fastrpc = {
    enable = true;
    package = pkgs.fastrpc;

    domains = {
      adsp = {
        payloadDirs = [
          "${socPackage}/QualcommBSP/Subsystem/qcsubsys_ext_adsp8480/ADSP"
        ];
        arch = null;
        listeners = {
          root.enable = false;
          audioPd.enable = false;
          sensorsPd.enable = false;
        };
      };

      cdsp = {
        payloadDirs = [
          "${socPackage}/QualcommBSP/NPU/qcnspmcdm8480/CDSP"
        ];
        arch = "v81";
        listeners = {
          root.enable = true;
          audioPd.enable = false;
          sensorsPd.enable = false;
        };
      };

      cdsp1 = {
        payloadDirs = [ ];
        arch = null;
        listeners = {
          root.enable = false;
          audioPd.enable = false;
          sensorsPd.enable = false;
        };
      };

      gdsp0 = {
        payloadDirs = [ ];
        arch = null;
        listeners = {
          root.enable = false;
          audioPd.enable = false;
          sensorsPd.enable = false;
        };
      };

      gdsp1 = {
        payloadDirs = [ ];
        arch = null;
        listeners = {
          root.enable = false;
          audioPd.enable = false;
          sensorsPd.enable = false;
        };
      };

      mdsp = {
        payloadDirs = [ ];
        arch = null;
        listeners = {
          root.enable = false;
          audioPd.enable = false;
          sensorsPd.enable = false;
        };
      };

      sdsp = {
        payloadDirs = [ ];
        arch = null;
        listeners = {
          root.enable = false;
          audioPd.enable = false;
          sensorsPd.enable = false;
        };
      };
    };
  };
}
```
