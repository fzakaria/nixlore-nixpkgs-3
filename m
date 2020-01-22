From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway: 1.2 -> 1.4, wlroots: 0.8.1 -> 0.10.0
Date: Wed, 22 Jan 2020 20:46:54 +0000
Message-ID: <76787.c577377864@nixpkgs.nixlore.dev>
In-Reply-To: <76787@nixpkgs.nixlore.dev>
References: <76787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76787#issuecomment-577377864
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some testing/reviews this should be finally ready to be merged :tada:.

Regarding cage: 0.1.1 doesn't build with wlroots 0.10.0 and IMO backporting the patches is dangerous (I'm not familiar with the codebase and might miss other important changes, but e.g. FreeBSD seems to do this successfully [patch-wlroots-0.9](https://github.com/freebsd/freebsd-ports/blob/6f00c075fe2ef9421c6d5be722c7b81c7dc67841/x11-wm/cage/files/patch-wlroots-0.9)). Therefore I decided to use the master version. An alternative would e.g. be to override wlroots back to the old (compatible) version. Any (strong) opinions regarding this?
