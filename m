From: "CarlHMitchell" <CarlHMitchell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating home happens before /home is mounted
Date: Sat, 22 Jul 2023 00:34:26 +0000
Message-ID: <6481.c1646357799@nixpkgs.nixlore.dev>
In-Reply-To: <6481@nixpkgs.nixlore.dev>
References: <6481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6481#issuecomment-1646357799
X-GitHub-Login: CarlHMitchell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm the user from that Discourse thread.

Trying to use tmpfs for `/home` runs into this issue. In my case I can work around it (for a single user setup) by just making the tmpfs mount as `/home/<user>` in the hardware configuration. Of course there's nothing that strictly requires it to be there for a tmpfs `/home`, one could add a tmpfs `fileSystems` entry to a user-specific part of the Nix config. I also suspect it's possible to get a bind mount to work, or to use `boot.initrd.postMountCommands` to create the necessary directories (if you mark it as `neededForBoot = true;`).
