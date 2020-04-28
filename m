From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: removing linux kernel config option gives error: option not set correctly: CGROUP_WRITEBACK (wanted 'n', got 'y')
Date: Tue, 28 Apr 2020 12:18:22 +0000
Message-ID: <83480.c620569409@nixpkgs.nixlore.dev>
In-Reply-To: <83480@nixpkgs.nixlore.dev>
References: <83480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83480#issuecomment-620569409
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`CGROUP_WRITEBACK` is a boolean option within the kernel, depending on `CGROUPS [=y] && MEMCG [=y] && BLK_CGROUP [=y]` which can't be deselected.
