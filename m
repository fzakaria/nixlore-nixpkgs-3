From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install --max-jobs 16 --cores 16 downloads sequentially
Date: Wed, 21 Nov 2018 16:06:37 +0000
Message-ID: <27400.c440720419@nixpkgs.nixlore.dev>
In-Reply-To: <27400@nixpkgs.nixlore.dev>
References: <27400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27400#issuecomment-440720419
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have confirmed on 18.09 that `--max-jobs` and `--cores` are passed from `nixos-install` to `nix build`. Note that on the livecd many objects are being copied from the disk instead of being downloaded. It's hard to verify that the HTTP requests are concurrent, but I believe they are. Can we close this or is there more work to be done?
