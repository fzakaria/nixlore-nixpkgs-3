From: "jevankovich" <jevankovich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use F2FS instead of ext4 in SD card images
Date: Wed, 25 Nov 2020 22:23:29 +0000
Message-ID: <42242.c733972082@nixpkgs.nixlore.dev>
In-Reply-To: <42242@nixpkgs.nixlore.dev>
References: <42242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42242#issuecomment-733972082
X-GitHub-Login: jevankovich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be a few days before I'm able to tidy this up and get it PR ready.

Things left to do:
- Make sure other sd images did not break in the process (I know most of them did, since I changed option names)
- Add deprecation notices to the old `/firmware` based options
- Make sure that things that should be deterministic, are
  - related to that, I saw some `LD_PRELOAD` errors arising on account of using `faketime` when building the F2FS partition.
    I'm unsure if this is a qemu thing or an aarch64 thing.
- I kind of feel like the partition expansion option in stage-1 should be its own PR, but I'm rather unsure on that, since nothing else is driving that change.
