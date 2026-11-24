From: "NoobInTheNet" <NoobInTheNet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgbackrest: 2.58.0 -> 2.60.2
Date: Tue, 24 Nov 2026 15:44:38 +0000
Message-ID: <589381.c7136537200@nixpkgs.nixlore.dev>
In-Reply-To: <589381@nixpkgs.nixlore.dev>
References: <589381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589381#issuecomment-7136537200
X-GitHub-Login: NoobInTheNet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124154438.nWWzKwG3Cmu0ePHuSNhkqZVDsKBooOX1wvlwu5Fh71A@z>

@tcoenraad @zaninime Heads-up: 2.59.0 introduced a regression for setups with several repositories and `archive-async`. While one repo fails, WAL stops reaching the healthy ones (pgbackrest/pgbackrest#2926). The fix is in pgbackrest/pgbackrest#2927, and I confirmed it works on Linux. No release yet.

This shouldn't hold up this PR: 2.60.1 is fine for single-repo setups, and getting it in before the 26.11 branch-off is the best path. Once pgBackRest releases the fix, I'll open a follow-up bump and ask for a backport to `release-26.11`.
