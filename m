From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transient failure in nixos installer tests: swap.target unit fails to start
Date: Mon, 01 Dec 2014 22:26:46 +0000
Message-ID: <5193.c65146251@nixpkgs.nixlore.dev>
In-Reply-To: <5193@nixpkgs.nixlore.dev>
References: <5193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5193#issuecomment-65146251
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by an ordering issues with the systemd autogenerate swap mountpoints. If the systemd autogenerate swap mount preceeds the fstab swap entry at boot it will cause the fstab entry to fail which breaks booting of the system and causes this transient failure.

My current idea for a workaround is to simply disable autogeneration of swap devices by nixos-generate-config and let the automounter in systemd do its thing. However, this doesn't fix the case where a user specifies a device and it gets preempted by systemd.

There should be a way to enforce a specific ordering where all of the user defined swap mountpoints come before systemd tries to automount swaps.
