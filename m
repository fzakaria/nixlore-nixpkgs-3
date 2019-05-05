From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Sun, 05 May 2019 11:33:47 +0000
Message-ID: <60943.c489417913@nixpkgs.nixlore.dev>
In-Reply-To: <60943@nixpkgs.nixlore.dev>
References: <60943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60943#issuecomment-489417913
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know why I didn't find that, I remember searching. Comparison:
- I know about VirtualBox -> VirtualBoxVM setuid, was planning to send that separately as I assumed it's for 5.2 too (not sure though), I will add it here.
- fix_kbuild.patch here is the same thing as fix-kernel-module-include.patch in #53120.
- fix_module_makefile_sed.patch which is not in #53120 is needed for non-hardening setup to work, otherwise runtime errors result when starting a VM.
- fix_printk_test.patch here which is not in #53120 is just cosmetic (prevents interesting kernel messages).
- #53120 removed i686-linux platform, not sure why, maybe just because nobody tests it?
- #53120 doesn't have the guest-additions zlib fix, this problem can be seen when using with nixops (missing library error).
- #53120 removed fix_kernincl.patch in guest additions, I suppose it's unneeded, I will try removing it too.
- I think my adjustment of qtx11extras.patch is better (will break less in the future and avoids unneeded linking to Qt5X11Extras).

How does one run the VM test?
