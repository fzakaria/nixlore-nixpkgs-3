From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {caddy2,h2o}: use hash of path as ETag in Nix store
Date: Sun, 29 Mar 2020 21:00:39 +0000
Message-ID: <83111.c605700728@nixpkgs.nixlore.dev>
In-Reply-To: <83111@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111#issuecomment-605700728
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig You were right to demand tests; these were broken due to failing to clear Last-Modified :)

Updated with fixes, refactoring, and tests (thanks to @yegortimoshenko). I also switched to using `snprintf` in the H2O patch, just in case `sizeof(ref->_etag.buf)` changes -- it's not part of the patch context so there's no airtight guarantee of safety in the face of unpredictable h2o changes without that. diffs are a weird format to work with.

@GrahamcOfBorg test caddy-etag h2o-etag
