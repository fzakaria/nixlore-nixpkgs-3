From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated btrfsprogs from 0.20-git -> 3.12
Date: Sun, 29 Dec 2013 01:18:55 +0000
Message-ID: <1419.c31308803@nixpkgs.nixlore.dev>
In-Reply-To: <1419@nixpkgs.nixlore.dev>
References: <1419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1419#issuecomment-31308803
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

random?
That's not what the utility is for. It's for setting the "received-uuid" of a parent volume.
Otherwise you cannot receive an incremental snapshot onto the originating source volume (only onto copies).
Ideally, btrfs receive should become smarter and not only check received-uuid, but uuid too in case received-uuid is empty.

Anyway, I agree this can become a separate package.
But as btrfs send is still unstable (produces broken output stream in some cases) I will wait for that first.

You might want to remove the .c file in your commit as it is no longer referred to.
