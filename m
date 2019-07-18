From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openrazer: init at 2.6.0
Date: Thu, 18 Jul 2019 04:11:38 +0000
Message-ID: <64552.c512657528@nixpkgs.nixlore.dev>
In-Reply-To: <64552@nixpkgs.nixlore.dev>
References: <64552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64552#issuecomment-512657528
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty much all the aforementioned changes have been made, thanks!

The one blocker I have right now is the kernel module, and how to access the src submodule if part of this is being moved to `python-modules` (per @FRidh)

That, and I'm still sort of new to modules and not sure how to deal with `kernelPackages`.
e.g. `error: attribute 'openrazer' missing`

context: `boot.extraModulePackages = [ config.boot.kernelPackages.openrazer ];`

Though I'm assuming this is related to the split between `python-modules` and `os-specific/linux`.
