From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: Support creating EFI images
Date: Tue, 12 Dec 2017 22:58:45 +0000
Message-ID: <32618.c351223352@nixpkgs.nixlore.dev>
In-Reply-To: <32618@nixpkgs.nixlore.dev>
References: <32618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32618#issuecomment-351223352
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Very cool! Main nitpick is that I'd be inclined to just have a three-valued option for a parameter called partition-scheme, maybe with none, legacy, or gpt/efi. That way we don't have to maintain asserts for nonsensical combinations of parameters.

Sounds like a good idea. I will implement that.

> A little sad about the mkfs going into the VM but oh well ￼ maybe I'll someday submit a patch for that.

In theory you can do tricks like https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/sd-image.nix#L99 but in the case of KVM actually being available that ends up being a net loss since it requires `dd`'ing hundreds of megabytes of mostly zeroes.
