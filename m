From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.gnupg.agent.enable = true generates warnings when .gnupg does not exist
Date: Tue, 23 Aug 2022 01:43:59 +0000
Message-ID: <29331.c1223416883@nixpkgs.nixlore.dev>
In-Reply-To: <29331@nixpkgs.nixlore.dev>
References: <29331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29331#issuecomment-1223416883
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this. Commenting to keep it alive. May not be a nix problem so much as a gpg-agent one; it should `mkdir -p $HOME/.gnupg` or something, and maybe warn, if that doesn't exist.

In my case I ran into it while restoring an existing (and working) [`configuration.nix`](https://github.com/pmarreck/nix_machine_configs/blob/2c9f165c7ff907d9e7af6a03e2dfcda2de4b86c5/system76_thelio_nixos/configuration.nix) after a disk degradation (imminent failure), which failed to restore the admin user despite the fact that I did define one, sigh... so it dumped me back into a rooted commandline
