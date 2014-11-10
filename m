From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: Enable source patching, patch shebangs, patch versions, fix recursive dependencies runtime
Date: Mon, 10 Nov 2014 16:55:59 +0000
Message-ID: <4922.c62415212@nixpkgs.nixlore.dev>
In-Reply-To: <4922@nixpkgs.nixlore.dev>
References: <4922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4922#issuecomment-62415212
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note in my original PR I also handled the case when src is a directory. In fact ghost doesn't build:

```
[q[q[qbuilding path(s) `/nix/store/jmnm968802c5vf6mqs6i5sbb93zidhkn-node-ghost-0.5.3'
[pbuilding /nix/store/jmnm968802c5vf6mqs6i5sbb93zidhkn-node-ghost-0.5.3
[punpacking sources
[3punpacking source archive /nix/store/jm2563q516wy3gzl36q0pvwp5vzm5n6n-ghost-0.5.3.tgz
tar: /nix/store/jm2563q516wy3gzl36q0pvwp5vzm5n6n-ghost-0.5.3.tgz: Cannot read: Is a directory
tar: At beginning of tape, quitting now
tar: Error is not recoverable: exiting now
[q[q[qbuilder for `/nix/store/5dxal46q14z8g7dlq2vq836g70syscpv-node-ghost-0.5.3.drv' failed with exit code 2
error: build of `/nix/store/5dxal46q14z8g7dlq2vq836g70syscpv-node-ghost-0.5.3.drv' failed
```

No idea how the src can be a directory instead of a tgz :S
