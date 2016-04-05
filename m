From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Fix gradle on Linux to find libstdc++.so.6 reference.
Date: Tue, 05 Apr 2016 09:40:55 +0000
Message-ID: <14454.c205731891@nixpkgs.nixlore.dev>
In-Reply-To: <14454@nixpkgs.nixlore.dev>
References: <14454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14454#issuecomment-205731891
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using patchelf would be cleaner, but I'm also in the situation that gradle downloads .so dependencies for the project I'm working on (a Minecraft mod) which wouldn't get patchelf'd, so I need to set library-path regardless.

That being said, the current version doesn't even get that far. A perfect solution might take a while, so I'd rather have something imperfect that works in the meantime. :)

(I called it a mod. It is, but mostly it's a DC electric simulator. It's neat! Take a look at https://electrical-age.net/... and that'll be my advocacy for the day. :P)

---

> Are you certain you don't have an old extracted libnative-platform.so in ~/.gradle/native/19/linux-amd64/libnative-platform.so (or similar)?

I deleted ~/.gradle before trying anything, and tested on a clean checkout of the EA git repository.
