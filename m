From: "glasserc" <glasserc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mount points are not created automatically on `nixos-rebuild switch`
Date: Mon, 11 May 2020 23:43:37 +0000
Message-ID: <87291.c627023721@nixpkgs.nixlore.dev>
In-Reply-To: <87291@nixpkgs.nixlore.dev>
References: <87291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87291#issuecomment-627023721
X-GitHub-Login: glasserc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I be running `systemd-fstab-generator` by hand? I assume not..

I tried adding a new NFS mount and running `nixos-rebuild switch` and then `systemctl list-units | grep mnt`. Interestingly, it shows `backups` now (as `loaded mounted active`), but not the one I added. Doing `systemctl start mnt-taos-new.mount` does actually work. I wouldn't have even tried it because it didn't show up in `systemctl`. This could be user error (I'm not very knowledgeable about systemd) or a documentation issue (it would be great if the NixOS documentation instructed the user to use `systemd` to mount filesystems instead of whatever they might have been used to).
