From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Thu, 19 Nov 2015 19:03:28 +0000
Message-ID: <11156.c158159043@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-158159043
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trishume I'm thinking about that and I feel that it **may** be possible. `docker save` would be the derivation output of an image. At this point inside nix, run the docker daemon with custom paths, `docker load`, `docker build` and finally `docker save`. It all depends if the docker daemon may run as a user and with enough privileges for creating his filesystems inside nix.
At last, we may run these commands in a VM.

And yes, docker images with nix, if packages were properly optimized, would deliver the smallest images.
