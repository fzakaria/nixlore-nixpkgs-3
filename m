From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upsies: 2026.10.14 -> 2026.11.30
Date: Wed, 30 Dec 2026 01:31:58 +0000
Message-ID: <600663.c8206189135@nixpkgs.nixlore.dev>
In-Reply-To: <600663@nixpkgs.nixlore.dev>
References: <600663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600663#issuecomment-8206189135
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230013158.oQ-9nZo8RJtCl3fD_TLa7OJlOJcmWZBF8Niy7e0jCOg@z>

If I clone it manually I get

```
warning: the following paths have collided (e.g. case-sensitive paths
on a case-insensitive filesystem) and only one from the same
colliding group is in the working tree:

  'tests/data/predbs/GET.https___api.predb.net_type=search&q=bored+to+death+720p+bluray+x264&group=iNGOT&limit=100&page=1'
  'tests/data/predbs/GET.https___api.predb.net_type=search&q=bored+to+death+720p+bluray+x264&group=ingot&limit=100&page=1'
  'tests/data/predbs/GET.https___api.predb.net_type=search&q=dellamorte+dellamore+1994+1080p+bluray+x264&group=LiViDiTY&limit=100&page=1'
  'tests/data/predbs/GET.https___api.predb.net_type=search&q=dellamorte+dellamore+1994+1080p+bluray+x264&group=lividity&limit=100&page=1'
```

because darwin uses APFS which is case-insensitive by default.
Never seen a solution for it though!

related:
* #39308

In this specific case I'd probably just do a `postFetch` and delete those paths entirely, if you don't care about those tests.
