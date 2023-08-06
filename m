From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to enable serial console tty
Date: Sun, 06 Aug 2023 20:51:04 +0000
Message-ID: <84105.c1666965013@nixpkgs.nixlore.dev>
In-Reply-To: <84105@nixpkgs.nixlore.dev>
References: <84105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84105#issuecomment-1666965013
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, I'm trying to create VMs using nix. I've followed these steps and added: `boot.kernelParams = [ "console=ttyS0,115200" "console=tty0" ];` . However, when I try to access a vm via `virsh console` I am unable to interact with the VM and instead get dropped into a console with logs from systemd units. Is there a way to get an interactive console? Unfortunately, I don't have access to any GUI and networking isn't set up.
> 
> Any help would be appreciated!

You need to figure out what tty "virsh console" is actually using and make sure a getty is started on that one.
