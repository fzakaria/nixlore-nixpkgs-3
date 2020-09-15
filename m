From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch doesn't detect cuda 10-supported card
Date: Tue, 15 Sep 2020 05:34:34 +0000
Message-ID: <75079.c692475381@nixpkgs.nixlore.dev>
In-Reply-To: <75079@nixpkgs.nixlore.dev>
References: <75079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75079#issuecomment-692475381
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk regarding UX, when initially configuring nixos, I felt actually hesitant to add the `services.xserver.videoDrivers` stanza. It's not immediately clear whether this would fetch Xorg server&c (which was undesired). If I may say, I'd rather have a separate option that triggers `modprobe nvidia` (and, apparently, opengl too). It would've probably simplified troubleshooting, if nixos.wiki nvidia/cuda section pointed to `hardware.opengl` as well (just noticed that tensorflow page points to `hardware.opengl.setLdLibraryPath`)

It's still not exactly the same as declaring `nvidia_x11` a "runtime dependency" (if nix has such a notion) of `pytorchWithCuda` (we set `LD_LIBRARY_PATH`/enable symlink in user's `configuration.nix`, not in `pkgs/.../pytorch/default.nix`). I skimmed the nix manual, but still amn't quite sure: if I were to override pytorch locally, would it be possible to declare __in the derivation__ that certain environment variables are to be propagated to the shell?
