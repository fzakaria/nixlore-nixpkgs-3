From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd: Add thin-provisioning-tools binaries
Date: Tue, 11 Sep 2018 20:37:37 +0000
Message-ID: <46541.c420416971@nixpkgs.nixlore.dev>
In-Reply-To: <46541@nixpkgs.nixlore.dev>
References: <46541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46541#issuecomment-420416971
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run a system with thin lvm. To boot my system, initrd doesn't need all of these tools, only `thin-check` (which I currently add using `preLVMCommands`). I'm not sure the others are really necessary to boot.

Also I think adding thin lvm tools should be made conditional on actually using thin lvm instead of adding them "just in case".

IMO the best solution is a new NixOS options `boot.initrd.useThinLVM` (or whatever better name) that activates the kernel module and adds the necessary tool(s) to initrd.
