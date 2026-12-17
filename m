From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] meilisearch: 1.43.1 -> 1.60.1
Date: Thu, 17 Dec 2026 22:07:49 +0000
Message-ID: <603922.r6401165146@nixpkgs.nixlore.dev>
In-Reply-To: <603922@nixpkgs.nixlore.dev>
References: <603922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603922#pullrequestreview-6401165146
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not so sure we should backport this. There are some breaking changes throughout these releases. Given 26.05 is almost EOL and these issues don't seem that bad, I would skip the backport here.

Example breaking changes:
- https://github.com/meilisearch/meilisearch/releases/tag/v1.51.0
- https://github.com/meilisearch/meilisearch/releases/tag/v1.54.0
- https://github.com/meilisearch/meilisearch/releases/tag/v1.55.0

Especially relevant is that fact that the dumpless DB upgrade was only stabilized in 1.51.0. I wouldn't want to risk updating this many versions at once if there's no need for it.

Marking as "request changes" to prevent accidental merge, @happysalada feel free to dismiss if you disagree.
