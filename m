From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux>3.19.x fails to mount root ZFS on NVMe during stage 1
Date: Sun, 15 Nov 2015 10:24:03 +0000
Message-ID: <11003.c156799244@nixpkgs.nixlore.dev>
In-Reply-To: <11003@nixpkgs.nixlore.dev>
References: <11003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11003#issuecomment-156799244
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like we need to wait for the NVMe driver to finish enumerating all devices before starting the zpool import. This is not a unique problem to NixOS, other distros have needed to resolve this. 

The ordering can be done with systemd dependencies. 

I'll research how to have the NVMe driver raise an objection while it is enumerating, and lower it when the devices are available.
