From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build qemu-vm without KVM. Require KVM only for execution of VM.
Date: Tue, 24 Feb 2015 07:12:45 +0000
Message-ID: <6498.c75709823@nixpkgs.nixlore.dev>
In-Reply-To: <6498@nixpkgs.nixlore.dev>
References: <6498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6498#issuecomment-75709823
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused --- won't qemu_kvm still be built if you try to use this module, since it's used by the startVM script? What does this commit let you build that won't cause qemu_kvm to be built?

Also, it looks like this change would cause two copies of qemu to exist in the store.

I don't think I have the full context here... it would probably be better to page someone who's worked on this file. (Though I'm personally curious to know the context, i.e. why you want the change.)
