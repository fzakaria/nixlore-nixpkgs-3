From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add support for booting as Xen dom0 on EFI systems
Date: Mon, 19 Aug 2019 00:54:31 +0000
Message-ID: <60485.c522375472@nixpkgs.nixlore.dev>
In-Reply-To: <60485@nixpkgs.nixlore.dev>
References: <60485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60485#issuecomment-522375472
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst No, as per my previous comment:
> It would be nice to add NixOS tests for Xen booting, but from what I understand it would likely require some effort to get the test driver to talk to the Xen dom0 VM nested within the outer QEMU VM.

From what I remember, apparently Linux just doesn't run drivers for any QEMU devices if it has detected that it is a Xen guest; it doesn't expect to be *simultaneously* a QEMU and Xen guest. This includes the driver for the `virtio-serial` device that the NixOS test driver uses to talk to the test VMs. @cleverca22 should know more.
