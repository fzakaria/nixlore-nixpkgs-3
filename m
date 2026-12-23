From: "ekzyis" <ekzyis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: remove IFD when withNyx is enabled, set sourceRoot in nix
Date: Wed, 23 Dec 2026 09:49:46 +0000
Message-ID: <605980.r6476652001@nixpkgs.nixlore.dev>
In-Reply-To: <605980@nixpkgs.nixlore.dev>
References: <605980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605980#pullrequestreview-6476652001
X-GitHub-Login: ekzyis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of using the *_VERSION files (which are just revisions) for the version attribute, I just set the name attribute to the name of the main aflplusplus package and appended the sub-derivation's pname as the suffix.

Makes sense to use the version attribute! I wonder if we should put the version at the end because Nix splits `name` into `pname` and `version` after the first digit. We can use `inherit (aflplusplus) version;` for this, see suggestions. WDYT?
