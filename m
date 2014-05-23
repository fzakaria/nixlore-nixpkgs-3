From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix shell on containers, preserve session
Date: Fri, 23 May 2014 06:38:10 +0000
Message-ID: <2215.c43975701@nixpkgs.nixlore.dev>
In-Reply-To: <2215@nixpkgs.nixlore.dev>
References: <2215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2215#issuecomment-43975701
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this one works for me now as i made a few iterations to my lxc
config. I still have to check behaviour with libvirt-lxc and docker's lxc.

Still, nixos in container must not depend on systemd on the host. Also i'm
not so happy with nixos-containers, because they work only on nixos as a
host and solution with lxc will(is) more simple and portable(yes it works
on all linuxes from 2.6 something).
On May 21, 2014 12:52 AM, "lethalman" notifications@github.com wrote:

> @offlinehacker https://github.com/offlinehacker anyway, try spawning
> your container from within a systemd service instead of from shell.
> nixos-container works because systemd-nspawn resets the loginuid for the
> spawned tty. In fact, it does not work if you try systemd-nspawn from your
> user shell, rather it works as systemd service since it has the capability
> to reset the loginuid. This is what I understood so far.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/2215#issuecomment-43693606
> .
