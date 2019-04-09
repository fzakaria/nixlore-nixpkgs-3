From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd-bootchart
Date: Tue, 09 Apr 2019 17:45:37 +0000
Message-ID: <16902.c481359863@nixpkgs.nixlore.dev>
In-Reply-To: <16902@nixpkgs.nixlore.dev>
References: <16902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16902#issuecomment-481359863
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some functionality seems to have landed in the `systemd-analyze plot` command, but it's missing CPU and IO statistics, so bootchart still might make sense.

`bootchart` seems to work by only setting `SCHEDSTATS=y` (which alone should be safe).

As this is generally useful, and given other distros also enabled it [without visbile performance impact](https://github.com/NixOS/nixpkgs/pull/16902#issuecomment-238157563), we probably should, too.
