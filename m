From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add LOCALE_ARCHIVE to UNSECURE_ENVVARS
Date: Sat, 19 Dec 2026 21:50:01 +0000
Message-ID: <604526.r6426552199@nixpkgs.nixlore.dev>
In-Reply-To: <604526@nixpkgs.nixlore.dev>
References: <604526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604526#pullrequestreview-6426552199
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219215001.QuWb7cmJTmo6p0WluN4nv0afxc5M1tm0IFojldUTizs@z>

Yep, this is the more correct fix i believe. It'll work when a nixpkgs binary is executed in secure mode outside our wrapper setup, be that hand-rolled wrappers, imperative setups, something execing into a nixpkgs binary with AT_SECURE, or even other distros where nixos wrappers don't exist. I'll take a closer look tomorrow, but just looking at the diff (without any testing) this looks fine to me.

~~One detail i am unsure of: Do we need/want a fallback to `/run/current-system/sw/lib/locale/locale-archive` if `LOCALE_ARCHIVE` is unset entirely?~~ Never mind, this already exists line 20 in the patch, perfect!
