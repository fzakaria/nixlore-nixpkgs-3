From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: fix script syntax and VM args
Date: Tue, 25 Sep 2018 09:30:33 +0000
Message-ID: <34409.c424271814@nixpkgs.nixlore.dev>
In-Reply-To: <34409@nixpkgs.nixlore.dev>
References: <34409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34409#issuecomment-424271814
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb: The eval error would be gone by adding `diskInterface ? "virtio"` to the function args of `runInLinuxVM` and use that in the attribute set, but that would not really fix *anything*.

In practice however more fixing needs to be done, for example if you look at https://github.com/steveeJ/nixpkgs/blob/f777d2b719be0db4cb7819d5b6dbdd121db29a37/pkgs/build-support/vm/default.nix#L200, the code is essentially a no-op which **always** falls back to the `else` branch. I'm not sure what the original author has intended here and actually we shouldn't have something like this in `runInLinuxVM` *at all*, because it *already* allows passing arbitrary QEMU args, so there really is no need to add a special case for `diskInterface`.
