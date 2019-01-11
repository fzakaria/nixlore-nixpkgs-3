From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan setup instructions
Date: Fri, 11 Jan 2019 18:41:04 +0000
Message-ID: <52639.c453615839@nixpkgs.nixlore.dev>
In-Reply-To: <52639@nixpkgs.nixlore.dev>
References: <52639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52639#issuecomment-453615839
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems the following packages are needed

You do not need the validation layers or the tools for Vulkan to work (although the tools are useful for checking if it is indeed working).

> I figured it was XDG_DATA_DIRS so I fixed by setting

This is [set](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/opengl.nix#L147) when `hardware.opengl.enable = true;`, which is I think what causes `/run/opengl-driver` to exist in the first place.
