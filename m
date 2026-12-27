From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {linux,kmod}: patches for buidling with `CONFIG_MODULES` disabled
Date: Sun, 27 Dec 2026 03:01:01 +0000
Message-ID: <587564.r6518821704@nixpkgs.nixlore.dev>
In-Reply-To: <587564@nixpkgs.nixlore.dev>
References: <587564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587564#pullrequestreview-6518821704
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 I don't see anything wrong with merging something like this, I think. The empty `modules` output is a little awkward, but seems harmless. It's not like anything can realistically be confused by the presence of that output, given that anything trying to do module-related things (like building external modules or finding builtin modules) will just fail to do so anyway. It could be argued that this is just a kernel with no modules, so a modules output with no modules is sensible. But I dunno. I'd be curious what you think about that.
