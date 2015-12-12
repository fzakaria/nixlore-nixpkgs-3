From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot live cd
Date: Sat, 12 Dec 2015 15:48:48 +0000
Message-ID: <6265.c164162372@nixpkgs.nixlore.dev>
In-Reply-To: <6265@nixpkgs.nixlore.dev>
References: <6265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6265#issuecomment-164162372
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm thanks for the tests.

I think that in general we must print some more debugging info when `/dev/root` is not found. I hear about this problem too often.

The iso boot works by detecting a disk with `LABEL=NIXOS_ISO`, which is then symlinked to `/dev/root`. So when it fails we have to let people easily debug this stuff, like at least print the `blkid` output.
