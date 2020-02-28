From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Fix AArch64 build
Date: Fri, 28 Feb 2020 12:25:38 +0000
Message-ID: <81211.c592491223@nixpkgs.nixlore.dev>
In-Reply-To: <81211@nixpkgs.nixlore.dev>
References: <81211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81211#issuecomment-592491223
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While looking at this I noticed that `fetchpatch` can't actually fetch this patch file due to the SRI hash having a `/` in it. `fetchpatch` uses `tmpfile="$TMPDIR/${args.sha256}"` in `postFetch`, which expands to `/build/sha256-94jlP07t9kC5t9f4y0pWQt4V/fa0SkZfTsFQfXg5miw=`, which cannot be opened since the directory `/build/sha256-94jlP07t9kC5t9f4y0pWQt4V` doesn't exist.
