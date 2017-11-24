From: "orbekk" <orbekk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Munin: Fix broken plugins
Date: Fri, 24 Nov 2017 03:39:46 +0000
Message-ID: <31916.c346736692@nixpkgs.nixlore.dev>
In-Reply-To: <31916@nixpkgs.nixlore.dev>
References: <31916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31916#issuecomment-346736692
X-GitHub-Login: orbekk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I found two issues. Both hddtemp_smartctl and meminfo work for me now. 

Some plugins should run as root, hddtemp and meminfo happen to be such plugins. Added plugin level configuration to solve this. Without the wrappers, munin uses user-level state directories. This was broken with the preserve_environment.patch, so I updated it.

Some plugins are still broken (e.g., the munin plugin), but as far as I can tell there are no more regressions on the two systems I tested.

(Btw. I don't know why this worked before. :/)
