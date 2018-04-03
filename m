From: "clayt0nk" <clayt0nk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-minimal-17.09 fails to boot from USB
Date: Tue, 03 Apr 2018 00:45:59 +0000
Message-ID: <38116.c378092433@nixpkgs.nixlore.dev>
In-Reply-To: <38116@nixpkgs.nixlore.dev>
References: <38116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38116#issuecomment-378092433
X-GitHub-Login: clayt0nk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the encouragement and suggestions, guys, I am further along. The boot problem was procedural, I neglected to do a sync before removing the USB sticks and the result (per @dezgeg suggestion) was two different USB sticks with an incorrect nix-store.squashfs sha256sum. I think few people do OS installs so often as for it to become routine. I would suggest the documentation needs to list essential steps like doing a sync after writing the USB stick. Since most of the stick image is one file, a debugging footnote suggesting a sha256sum comparison of nix-store.squashfs on disk and on USB is a really elegant self-check.
