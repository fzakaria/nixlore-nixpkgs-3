From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: "Halo: The Master Chief Collection" fails to run on Proton
Date: Sun, 13 Nov 2022 06:31:30 +0000
Message-ID: <76516.c1312650621@nixpkgs.nixlore.dev>
In-Reply-To: <76516@nixpkgs.nixlore.dev>
References: <76516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76516#issuecomment-1312650621
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, please try the upcoming 22.11 release via `nixos-rebuild boot -p unstable -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/refs/heads/master.zip` + reboot if you can.  
It's trivial to revert back; just `nixos-rebuild boot`, reboot and delete the `unstable` link in `/nix/var/nix/profiles/system-profiles/`. Next GC will clean up the packages from unstable.
