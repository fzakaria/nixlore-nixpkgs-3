From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Group management is broken
Date: Fri, 21 Sep 2018 10:16:46 +0000
Message-ID: <46966.c423485101@nixpkgs.nixlore.dev>
In-Reply-To: <46966@nixpkgs.nixlore.dev>
References: <46966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46966#issuecomment-423485101
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-rebuild switch` is known to be non-atomic, I think it is a well-known problem (a generic interruption concern was mentioned in https://github.com/NixOS/nixpkgs/issues/24967 for example).

If `nixos-rebuild switch` can create a problem that is still a problem after a reboot, or if a group management problem survives a second `nixos-rebuild switch`, this would be news at least for me; I think your report is not claiming that but I could be wrong about that.

Or should this be converted into a documentation issue?
