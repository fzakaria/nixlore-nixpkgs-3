From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 2.6.0 -> 2.7.0
Date: Sat, 29 Feb 2020 20:00:41 +0000
Message-ID: <81406.c592988386@nixpkgs.nixlore.dev>
In-Reply-To: <81406@nixpkgs.nixlore.dev>
References: <81406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81406#issuecomment-592988386
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strangely enough I get a following error locally:
```
#  nix-build nixpkgs/nixos/tests/buildbot.nix 
these derivations will be built:
  /nix/store/dms8qk0z0zwc9x8w14h57hk4wgwjcy8l-vm-test-run-buildbot.drv
building '/nix/store/dms8qk0z0zwc9x8w14h57hk4wgwjcy8l-vm-test-run-buildbot.drv'...
starting VDE switch for network 1
running the VM test script
gitrepo: waiting for the VM to finish booting
gitrepo: starting vm
gitrepo # Formatting '/build/vm-state-gitrepo/gitrepo.qcow2', fmt=qcow2 size=536870912 cluster_size=65536 lazy_refcounts=off refcount_bits=16
gitrepo: QEMU running (pid 9)
gitrepo # qemu-system-x86_64: CPU model 'host' requires KVM
gitrepo: connected to guest root shell
gitrepo: (connecting took 0.00 seconds)
(0.17 seconds)
error: [Errno 32] Broken pipe
cleaning up
killing gitrepo (pid 9)
(0.00 seconds)
builder for '/nix/store/dms8qk0z0zwc9x8w14h57hk4wgwjcy8l-vm-test-run-buildbot.drv' failed with exit code 1
error: build of '/nix/store/dms8qk0z0zwc9x8w14h57hk4wgwjcy8l-vm-test-run-buildbot.drv' failed
```

**edit:** I don't have nested virtualization enabled in my VirtualBox.
