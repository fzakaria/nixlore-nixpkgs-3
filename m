From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild should use nix.* options when building nixpkgs
Date: Mon, 11 Mar 2024 13:29:59 +0000
Message-ID: <8160.c1988447267@nixpkgs.nixlore.dev>
In-Reply-To: <8160@nixpkgs.nixlore.dev>
References: <8160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8160#issuecomment-1988447267
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still relevant. Also affects "cross"-compilation via binfmt emulation (due to [this line](https://github.com/NixOS/nixpkgs/blob/b94a96839afcc56de3551aa7472b8d9a3e77e05d/nixos/modules/system/boot/binfmt.nix#L305)) in situations where ```boot.binfmt.emulatedSystems``` is set at the same time as the packages to be built are first introduced without having to do an intermediate rebuild (e.g. for declarative cross-arch VMs).
