From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.iso_minimal has a nondeterministic disk guid
Date: Sun, 24 Nov 2019 17:29:50 +0000
Message-ID: <74047.c557909794@nixpkgs.nixlore.dev>
In-Reply-To: <74047@nixpkgs.nixlore.dev>
References: <74047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74047#issuecomment-557909794
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the encouragement!

Looking closer, it *seems* the GPT is written by `xorriso` as invoked in `make-iso9660-image.sh`.

Unfortunately, while manually invoking `xorrito` with fewer flags and `-boot_image any gpt_disk_guid=9b332887141c401f89b654dae2524a82` indeed has the expected effect, adding that flag to the invocation `make-iso9660-image.sh` doesn't. Some more digging to do! :)
