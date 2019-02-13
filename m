From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/xserver: drop intel from videoDrivers
Date: Wed, 13 Feb 2019 19:58:28 +0000
Message-ID: <55583.c463345262@nixpkgs.nixlore.dev>
In-Reply-To: <55583@nixpkgs.nixlore.dev>
References: <55583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55583#issuecomment-463345262
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth thanks. It seems to look for OpenCL configuration in a place defined relative to `libGL`. Adding `beignet` to the packages for `opengl-driver` `buildEnv` seems to help.
```
Using default runtime: v4.0.30319
Id:0 Name:Intel(R) HD Graphics IvyBridge M GT2
    PreferredGroupSizeMultiple:16 ComputeUnits:16 ClockFrequency:1000
    MaxConstantBufferSize:134217728 MaxConstantArgs:8 MaxMemAllocSize:1610612736
```

@vcunat by now I mostly collect information for release notes.
