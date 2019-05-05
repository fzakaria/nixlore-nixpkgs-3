From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] memtest86-efi: init at 8.0
Date: Sun, 05 May 2019 10:46:07 +0000
Message-ID: <60967.c489414215@nixpkgs.nixlore.dev>
In-Reply-To: <60967@nixpkgs.nixlore.dev>
References: <60967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60967#issuecomment-489414215
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b @JohnAZoidberg Thanks for taking the time to review this.  You both had similar suggestions, so let me respond to them together:

> I propose to keep the free version as the default.

> This should be its own derivation (memtest86-efi for example) and we should keep the current memtest86 as-is for non-UEFI systems.

This sounds like a good plan.  I'll make this change.  I'll call this package `memtest86-efi` as suggested.

The reason I didn't do this from the beginning is because the current `memtest86` derivation is (extremely) out-of-date and marked as broken.  The company creating MemTest86 no longer supports it.  It is questionable as to whether or not anyone would ever want to use it.  I believe that the `memtest86` from this PR is the one that will be more heavily used going forward.  As such, I think the derivation from this PR should be called `memtest86`, while the older one should get a name like `memtest86-bios` if anyone takes the time to resurrect it.
