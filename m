From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Stage 1 boot broken for build-vm
Date: Wed, 31 Aug 2016 18:14:54 +0000
Message-ID: <18159.c243852423@nixpkgs.nixlore.dev>
In-Reply-To: <18159@nixpkgs.nixlore.dev>
References: <18159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18159#issuecomment-243852423
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, if certain filesystems need special treatment, it's nicer to have an option in the filesystem, similar to the `neededForBoot` flag.

And it's not clear what the semantics of `specialFileSystems` is. It seems to implicitly be "those filesystems that should be mounted in a QEMU VM anyway".
