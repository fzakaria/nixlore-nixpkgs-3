From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg fails to run by default when run under KVM
Date: Tue, 17 Mar 2015 05:24:35 +0000
Message-ID: <1994.c82115978@nixpkgs.nixlore.dev>
In-Reply-To: <1994@nixpkgs.nixlore.dev>
References: <1994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1994#issuecomment-82115978
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat It appears that @shlevy's patch hasn't been applied to master yet.

There is no `CONFIG_DRM_CIRRUS_QEMU` option defined in our kernel config, which means that we'll just pick-up whatever the kernel selects as default.

Also, if we apply @shlevy's patch, perhaps we should also revert @vcunat's change to use the `modesetting` driver, since the `cirrus` driver appears to be more robust, according to the @VShell's comment?
