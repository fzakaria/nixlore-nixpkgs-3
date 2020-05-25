From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support user-data in minimal ISO image (Was: Add cloud-init service to minimal ISO)
Date: Mon, 25 May 2020 16:12:55 +0000
Message-ID: <39076.c633638671@nixpkgs.nixlore.dev>
In-Reply-To: <39076@nixpkgs.nixlore.dev>
References: <39076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39076#issuecomment-633638671
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some distros seem to be moving to [coreos/ignition](https://github.com/coreos/ignition), which is also a (small) Go binary, but I'm not sure if this can be a replacement, and how well it'd integrate with NixOS.

Ignition does not look too bad after grepping through the code. They only reference to `/usr/` is `/usr/lib/ignition` and but can be overwritten exporting `SYSTEM_CONFIG_DIR`. All executables are looked up through PATH rather than absolute paths...

I think the main issue is that it requires systemd in initrd, which is not what we do right now.
