From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: Support creating EFI images
Date: Tue, 12 Dec 2017 22:49:30 +0000
Message-ID: <32618.c351221294@nixpkgs.nixlore.dev>
In-Reply-To: <32618@nixpkgs.nixlore.dev>
References: <32618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32618#issuecomment-351221294
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very cool! Main nitpick is that I'd be inclined to just have a three-valued option for a parameter called `partition-scheme`, maybe with `none`, `legacy`, or `gpt`/`efi`. That way we don't have to maintain asserts for nonsensical combinations of parameters.

A little sad about the `mkfs` going into the VM but oh well 😄  maybe I'll someday submit a patch for that.
