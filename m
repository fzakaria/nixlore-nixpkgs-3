From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UEFI-booted NixOS keeps at least 2 generations in the boot table
Date: Thu, 05 Feb 2015 14:43:31 +0000
Message-ID: <6175.c73056724@nixpkgs.nixlore.dev>
In-Reply-To: <6175@nixpkgs.nixlore.dev>
References: <6175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6175#issuecomment-73056724
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that garbage collecting the system from which the machine has been booted is a wee bit aggressive. After all, that profile contains stuff `nixos-rebuild switch` cannot replace, i.e. kernel modules.
