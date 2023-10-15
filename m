From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling persistent user instance systemd
Date: Sun, 15 Oct 2023 16:10:02 +0000
Message-ID: <3702.c1763435757@nixpkgs.nixlore.dev>
In-Reply-To: <3702@nixpkgs.nixlore.dev>
References: <3702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3702#issuecomment-1763435757
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it shouldn't matter if `/var/lib/systemd/linger` persists -- it'll get recreated on activate, and `systemctl enable-linger` should also make sure the user's slice starts. So maybe it doesn't start _exactly_ on boot but it should start on activate at the latest.

Something that I think may be worth addressing, raised by SuperSandro2000 [here](https://github.com/NixOS/nixpkgs/pull/260248/files/e648d4646589c380ff3a9fb57824eacef1cee412#r1359637530), is that this change makes it impossible to mutably manage linger even if `mutableUsers` is set.

We could make it contingent on `mutableUsers = false`, or we could make the default value `null` rather than `false` and only enable/disable-linger for users where it's explicitly set -- I think the latter would make the activation script a bit more complicated, but I prefer it.
