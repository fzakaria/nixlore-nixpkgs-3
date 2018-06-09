From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_18.03-pinentry-debian-patch_-_anonscm.debian.or?= =?utf-8?q?g_has_migrated_to_sals=E2=80=A6?=
Date: Sat, 09 Jun 2018 10:30:18 +0000
Message-ID: <41708.c395958217@nixpkgs.nixlore.dev>
In-Reply-To: <41708@nixpkgs.nixlore.dev>
References: <41708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41708#issuecomment-395958217
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although  `anonscm.debian.org` is not available anymore, this should normally not cause problems for 18.03 since all the patches are cached in `cache.nixos.org` and accessed via their hash, so no download from the original URL is necessary. On `release-18.03` I think these URLs are not worth fixing unless they cause a build to fail.
We should migrate the patch urls on `master` to use `salsa.debian.org` eventually. There's no rush because of the caching. Please don't use `sources.debian.org`, see https://github.com/NixOS/nixpkgs/pull/41611#issuecomment-395957388
