From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Black screen with amdgpu - AMD Radeon Pro WX3100
Date: Fri, 08 Feb 2019 15:47:24 +0000
Message-ID: <55407.c461846330@nixpkgs.nixlore.dev>
In-Reply-To: <55407@nixpkgs.nixlore.dev>
References: <55407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55407#issuecomment-461846330
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found a solution, although it is probably not the best, as the auto detection of cards and outputs worked on the ubuntu live system.
I removed `"intel"` from the set of `videoDrivers` (not needed, just to prevent generating a `Device` block with intel driver and the AMD `BusID`). Then I added the following:
```nix
services.xserver.deviceSection = ''
  BusID "PCI:2:0:0"
'';
```

So far, it looks working - even poweroff works now without interruption. So this seems to be done, but I'd be happy to:
 - Either have the ability to assing the `BusID` per driver
 - Or not requiring this workaround.
