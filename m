From: "plchldr" <plchldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdgpu-pro: 16.40 -> 16.50
Date: Fri, 06 Jan 2017 22:08:38 +0000
Message-ID: <21502.c271022581@nixpkgs.nixlore.dev>
In-Reply-To: <21502@nixpkgs.nixlore.dev>
References: <21502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21502#issuecomment-271022581
X-GitHub-Login: plchldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure so that's what I did:
```
git clone https://github.com/corngood/nixpkgs.git
cd nixpkgs/
git checkout amdgpu-pro-update
sudo nixos-rebuild switch -I nixpkgs=./
-> the usual "Permission denied" error ..
sudo rm -rf /var/tmp/*
sudo nixos-rebuild switch -I nixpkgs=./
```
Scores in glmark2 and glxgears improved quite a bit, Dota2 and CS:GO are still working. However Dota2-vulkan doesn't start with the same error as 16.40.
How to test vdpau and OpenCL?
