From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide options for storing secrets outside the Nix store
Date: Wed, 21 Mar 2018 12:56:15 +0000
Message-ID: <24288.c374927052@nixpkgs.nixlore.dev>
In-Reply-To: <24288@nixpkgs.nixlore.dev>
References: <24288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24288#issuecomment-374927052
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth Your problem is just a different manifestation of an architectural flaw.

I solution I came up with:
The /nix/store of an OS using Nix (e.g. NixOS) could check if the file / path requested is allowed for the caller *environment*, *container* or *user*. The store would be mounted using e.g. fuse or a custom kernel module which communicates with the nix daemon.
This would fix the information leak once an for all. Of course, a binary cache would still serve your plaintext files.

To supply *secrets* to a machine, I think that the method `nixops send-keys` demonstrates is perfect for online machines (VPS, Server etc.). For offsite, embedded, "install and forget" machines this could also be made permanent by doing `scp -R secrets_of_machine machine:/etc/secrets` and then on the machine creating a bootup systemd unit with `cp -r /etc/secrets/ /run`
