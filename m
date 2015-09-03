From: "ragnard" <ragnard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Docker fixes
Date: Thu, 03 Sep 2015 19:39:57 +0000
Message-ID: <9638.c137553538@nixpkgs.nixlore.dev>
In-Reply-To: <9638@nixpkgs.nixlore.dev>
References: <9638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9638#issuecomment-137553538
X-GitHub-Login: ragnard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Valid points. From what I could gather this seemed to be an issue with devicemapper running under qemu, so I tried another storage driver and it worked. Storage driver option is a bit tricky, since it will vary depending on how the rest of the system is configured. Ie. if you use zfs, you _might_ want to use zfs, same for btrfs, you might want to use overlay if your kernel version supports it. Not sure what the best way to expose that is. I think a "storageDriver" option for the docker module does make sense, just not sure what a sensible default would be.
