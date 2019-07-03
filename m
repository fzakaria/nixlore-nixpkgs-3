From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 5.3.0 -> 5.4.0 + patches for CVE-2019-10161, CVE-2019-10166, CVE-2019-10167 and CVE-2019-10168
Date: Wed, 03 Jul 2019 19:25:27 +0000
Message-ID: <63921.c508225237@nixpkgs.nixlore.dev>
In-Reply-To: <63921@nixpkgs.nixlore.dev>
References: <63921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63921#issuecomment-508225237
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here seems to be as good a place as any to document _why_ one of the patches doesn't work on darwin. After some investigation it turns out it's for the same reason we build from the tarball on darwin, and that's because darwin's `rpcgen` is a bit weird and troublesome. One result of this is not being able to handle `libvirt`'s protocol `.x` files. It seems we use the tarball on darwin because it comes with pre-generated protocols, so we don't have to worry about `rpcgen` troubles.

The patch in question however touches one of the source's `.x` files and therefore prompts a rebuild of it, which fails.

Now, it is _possible_ for a macos `rpcgen` to build `libvirt`'s `.x` files - homebrew seem to have managed to get it working, which is what is used by `libvirt`'s travis: https://libvirt.org/git/?p=libvirt.git;a=blob;f=.travis.yml;h=b510c810835f2f8447e

Related thread: https://www.redhat.com/archives/libvir-list/2017-January/msg00937.html
