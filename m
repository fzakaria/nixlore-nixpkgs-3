From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: Unable to migrate VMs between 2 NixOS hosts due to different qemu-kvm paths
Date: Sun, 27 Jan 2019 04:07:22 +0000
Message-ID: <22791.c457887394@nixpkgs.nixlore.dev>
In-Reply-To: <22791@nixpkgs.nixlore.dev>
References: <22791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22791#issuecomment-457887394
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to solve a similar problem (starting a VM I hadn't run in a long while) by using `virsh edit VMNAME` and changing the `<emulator>` value to `/run/current-system/sw/bin/qemu-kvm`.

I'm not sure how the machine definition ends up using the absolute path of the emulator, nor whether this fix will get overwritten eventually. It did get me out of a fix, though.
