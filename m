From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer builds derivations on host store
Date: Wed, 12 Jul 2017 05:19:26 +0000
Message-ID: <27307.c314650461@nixpkgs.nixlore.dev>
In-Reply-To: <27307@nixpkgs.nixlore.dev>
References: <27307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27307#issuecomment-314650461
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we can create a `/new-root/nix-storage` and mount that on top of `/nix/store` using `unionfs` so that we use the new disk as temporary storage?

There's two disadvantages of that approach though that I can see:
 
1. The target disk needs to have at least twice the amount of storage as the final system profile requires
2. There will be an unnecessary copy from `/nix/store` to `/new-root/nix/store`, even though `/nix/store` is already mostly on the target disk.
