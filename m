From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix store on nilfs2 does not work out of the box
Date: Tue, 06 Aug 2019 22:47:34 +0000
Message-ID: <65548.c518871728@nixpkgs.nixlore.dev>
In-Reply-To: <65548@nixpkgs.nixlore.dev>
References: <65548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65548#issuecomment-518871728
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, thanks for the reference! I'm not quite sure if it needs to run form `initrd`. It better run from `initrd` if there is a chance that the root filesystem becomes full and the system needs to write stuff for booting... not sure how realistic that is. Otherwise it should be fine to run in a `systemd` service after startup.
There is one additional issue with e.g. the nix store though: `nilfs_cleanerd` will only run on an rw mount. Not sure what the right approach is here, maybe the solution doesn't have to be in the official module. People with that setup can just add an additional rw mount..
