From: "alexandergall" <alexandergall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-utils: fix build recipe
Date: Tue, 22 Aug 2017 08:32:46 +0000
Message-ID: <28007.c323957500@nixpkgs.nixlore.dev>
In-Reply-To: <28007@nixpkgs.nixlore.dev>
References: <28007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28007#issuecomment-323957500
X-GitHub-Login: alexandergall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This stuff is pretty convoluted :/  But I think this patch is still fine. The module you refer to arranges that all dependencies are copied to the `bin` directory for the `extra-utils` in the `initrd`. It explicitly copies the original `growpart`, not the one with the wrapper from the `cloud-utils` package. So, the `$out/bin` I have removed here doesn't matter for the `grow-partition.nix` module.

The symlink is clearly not needed here (and broken for this package) and neither is it needed for `growpart` to work in `grow-partition.nix`.

Am I missing something?
