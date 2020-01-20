From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit: add version with gc64 enabled
Date: Mon, 20 Jan 2020 13:10:49 +0000
Message-ID: <77800.c576267671@nixpkgs.nixlore.dev>
In-Reply-To: <77800@nixpkgs.nixlore.dev>
References: <77800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77800#issuecomment-576267671
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating the default from beta3 to latest 2.1 commit would hopefully be safe enough, _except_ for that triggering `LJ_GC64` by default, I'm afraid.  Well, even 2.0 has seen many fixes since the last release (2.0.5, also May 2017).

I feel like we don't want to have `LJ_GC64` on the default luajit 2.1 version _yet_.  I suspect only the most active lua packages have patched their light userdata.  For now upstream supports turning it off by `-DLUAJIT_DISABLE_GC64`.  Well, this PR actually started with the intention to test the `LJ_GC64` mode separately for now.

I also hope the situation with forks and releases will get clearer soon.
