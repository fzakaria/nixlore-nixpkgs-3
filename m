From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 17:16:25 +0000
Message-ID: <531657.c4721393901@nixpkgs.nixlore.dev>
In-Reply-To: <531657@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#issuecomment-4721393901
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616171625.BeI_GvxA7jTmgeplqQMWZwk_PwXCDUxkoJUmAxjiniQ@z>

- __structuredAttrs is now enforced
- Added missing maintainers entry to config hook
- Fixed resource exhaustion during download for large lockfiles (instead of starting ALL downloads immediately, they are now batched at 8 concurrent downloads, perhaps this should use NIX_BUILD_CORES?)
- switched to lib.extendMkDerivation
