From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Sun, 16 Apr 2017 16:14:46 +0000
Message-ID: <23026.c294359971@nixpkgs.nixlore.dev>
In-Reply-To: <23026@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#issuecomment-294359971
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've moved the `chown` of the Nix store back to `nixos-install.sh` for now. My hesitation comes from the recent user namespace work in Nix builders and I think we use seccomp to prevent `chown`/`chgrp` calls from inside builders. I have another way to change ownership inside LKL for the image builder, but until we resolve whether builders should be able to `chown` (in temporary build folders; obviously the store has one owner) I'm going to leave the `chown` call in `nixos-install` and the upcoming image script.

I also added some other checks to the installer tests to make sure other things are being done properly. For a while we generated images with invalid Nix registration data, so I added a verify, and I also added a non-root user to make sure that the daemon is set up correctly and that users can use it to run builds.
