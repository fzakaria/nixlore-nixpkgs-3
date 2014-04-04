From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: update to 1.0.1, fix&update dependencies, gtk3 support
Date: Fri, 04 Apr 2014 22:13:24 +0000
Message-ID: <2015.c39616867@nixpkgs.nixlore.dev>
In-Reply-To: <2015@nixpkgs.nixlore.dev>
References: <2015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2015#issuecomment-39616867
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going back and forth (many times) between this pull and the channel and I've gotten virt-manager 0.9.x into a bad state so I cannot create new machines:

```
Uncaught error validating install parameters: 'NoneType' object has no attribute 'set_parent'
```

(But virt-manager 1.x works.)

I'll try with a reboot and maybe some "nixos-rebuild switch -p virtmanager" instead of "nixos-rebuild test".

Anyway, what I've found so far:

virt-manger doesn't auto-detect a default hypervisor anymore:

```
Could not detect a default hypervisor. Make sure the appropriate virtualization packages are installed (kvm, qemu, libvirt, etc.), and that libvirtd is running.

A hypervisor connection can be manually added via File->Add connection
```

This is annoying but not a blocker for merge, IMHO.

What is (possibly) a bit worse is that there is an issue with spice + QXL (the new default graphics setup for VMs) which results in black screen after the grub menu. There is an easy work-around for it though; switching from QXL to Cirrus after creating the VM and it'll work.
