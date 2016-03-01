From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-non-free: init @ 15.12
Date: Tue, 01 Mar 2016 07:00:12 +0000
Message-ID: <13567.c190583201@nixpkgs.nixlore.dev>
In-Reply-To: <13567@nixpkgs.nixlore.dev>
References: <13567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13567#issuecomment-190583201
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The outstanding issue which exists (which also exists in ati_unfree) is that a machine needs to be powered off completely after installation or update. A reboot does not have the desired effect. I am unsure if it is because I use efi or if it is the driver or a systemd issue but after a reboot, the module will fail with the following found in journalctl:
```
Feb 20 03:51:49 Grimlock kernel: <6>[fglrx] Try to set gart size 2697M failed, should be within 0M and 0M. Discard the setting.
Feb 20 03:51:49 Grimlock kernel: <3>[fglrx:mc_heap_add_reserved_range] *ERROR* Can not allocate dummy heap
Feb 20 03:51:49 Grimlock kernel: <3>[fglrx:MCIL_AllocateMemory] *ERROR* Can not allocate requested gart cacheable memory for IVRING
Feb 20 03:51:49 Grimlock kernel: <6>[fglrx] IRQ 34 Enabled
Feb 20 03:51:49 Grimlock kernel: <6>[fglrx] Reserved FB block: Shared offset:0, size:1000000 
Feb 20 03:51:49 Grimlock kernel: <6>[fglrx] Reserved FB block: Unshared offset:7738000, size:4000 
Feb 20 03:51:49 Grimlock kernel: <6>[fglrx] Reserved FB block: Unshared offset:773c000, size:5c4000 
Feb 20 03:51:49 Grimlock kernel: <6>[fglrx] Reserved FB block: Unshared offset:7ff8000, size:8000 
Feb 20 03:51:49 Grimlock kernel: <6>[fglrx] Reserved FB block: Unshared offset:bfff3000, size:d000 
Feb 20 03:51:49 Grimlock kernel: <3>[fglrx:firegl_cmmqs_init] *ERROR* CMMQS initialization is failed.
Feb 20 03:51:49 Grimlock kernel: <3>[fglrx:hal_init_gpu] *ERROR* CMMQS Initialization failed: hal_init_gpu
Feb 20 03:51:49 Grimlock kernel: <6>[fglrx] device open failed with code -1
```
Powering the device completely off and then powering it on again solves the issue.
Edit: Bug in the driver http://ati.cchtml.com/show_bug.cgi?id=831
