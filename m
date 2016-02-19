From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added boot.initrd.logCommands and boot.logCommands in order to log the command output from early userspace in stage-1 and stage-2
Date: Fri, 19 Feb 2016 11:43:44 +0000
Message-ID: <13119.c186183645@nixpkgs.nixlore.dev>
In-Reply-To: <13119@nixpkgs.nixlore.dev>
References: <13119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13119#issuecomment-186183645
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nathan7 It follows the structure of the rest of the init scripts. There is no conditional interpolation elsewhere for boolean options. If I did, then the the script would have to be injected from the `*.nix` files. And if you look at `stage-1.nix` and `stage-2.nix`, there's no bash injection occuring there.
