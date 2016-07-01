From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashcat: 2.0.0 -> 3.0.0
Date: Fri, 01 Jul 2016 09:04:02 +0000
Message-ID: <16623.c229896194@nixpkgs.nixlore.dev>
In-Reply-To: <16623@nixpkgs.nixlore.dev>
References: <16623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16623#issuecomment-229896194
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No you need a working OpenCL installation, meaning you need a .icd file in `/etc/OpenCL/vendors`.

Right now I think only Nvidia boxes or non-nixos boxes might work: https://github.com/zimbatm/nixpkgs/blob/hashcat-3.0.0/nixos/modules/hardware/video/nvidia.nix#L65 . That's why I was trying to add the intel sdk ^_^

Another thing I tried is adding this to my configuration.nix:

```
environment.etc."OpenCL/vendors/intel-beignet.icd".source =
    "${pkgs.beignet}/etc/OpenCL/vendors/intel-beignet.icd";
```

Which gets me past the `ERROR: clGetPlatformIDs() : -1001 : CL_UNKNOWN_ERROR` but gives me something else instead:

```
 Device #1: Kernel m00000_a0.4251ce2a.kernel not found in cache! Building may take a while...
ASSERTION FAILED: Fail to compile kernel, may need to increase reserved registers for spilling.
  at file /tmp/nix-build-beignet-1.1.2.drv-0/Beignet-1.1.2-Source/backend/src/backend/gen_program.cpp, function virtual gbe::Kernel* gbe::GenProgram::compileKernel(const gbe::ir::Unit&, const string&, bool), line 202
Trace/breakpoint trap
```
