From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_mount and systemd-user - (pam_mount.c:477): warning: could not obtain password interactively
Date: Tue, 12 Feb 2019 10:53:51 +0000
Message-ID: <50447.c462713434@nixpkgs.nixlore.dev>
In-Reply-To: <50447@nixpkgs.nixlore.dev>
References: <50447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50447#issuecomment-462713434
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From skimming through `nixos/modules/security/pam.nix`, I only see it once in `auth`, `password` and `session`.

There's a configuration similar to your proposed change at https://wiki.archlinux.org/index.php/pam_mount#Login_manager_configuration, skipping `pam_mount` if the service is `systemd-user` - I wonder why it only needs to be skipped there…

Could you elaborate a bit further, maybe with a minimal nixos configuration to reproduce the issue?
I could then follow-up, fix and add a NixOS test to it.
