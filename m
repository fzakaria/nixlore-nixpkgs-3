From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newlib is missing hardware floating support
Date: Wed, 28 Nov 2018 19:39:01 +0000
Message-ID: <51184.c442577414@nixpkgs.nixlore.dev>
In-Reply-To: <51184@nixpkgs.nixlore.dev>
References: <51184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51184#issuecomment-442577414
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think in this case we should support multilib here since that is what ARM does. It shouldn't be too expensive as they're pretty small runtimes. Plus this will probably fix qmk_firmware, which use ```mfloat-abi=hard```.

https://hydra.nixos.org/job/nixpkgs/trunk/qmk_firmware.x86_64-linux
