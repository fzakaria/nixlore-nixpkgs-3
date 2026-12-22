From: "c0d3h01" <c0d3h01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-26.05] electron_{43,44,45}: updates
Date: Tue, 22 Dec 2026 16:09:58 +0000
Message-ID: <605986.r6463698444@nixpkgs.nixlore.dev>
In-Reply-To: <605986@nixpkgs.nixlore.dev>
References: <605986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605986#pullrequestreview-6463698444
X-GitHub-Login: c0d3h01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222160958.ULi6bSH2qi9ya1aVWKkqwmnbFKsDiiM1ccHVfNCMZac@z>

Diff is nominal. Bin, chromedriver and headers hashes all match upstream. `info.json` for 43/44/45 is identical to master, and the only bin delta is the x86_64-darwin hashes, as you called out. GN flags match upstream `all.gn`. Dropping the `< 43` branch is a no-op, nothing below 43 builds from source here.

One open item before I'm go: has `electron-source.electron_{43,44,45}` been built on this branch? The only build data I see is from master in #604736. 26.05 flies a different config (own yarn-berry, Rust 1.98, TypeScript), so master results don't fully qualify it. Green x86_64-linux builds on this branch would close it out.

Minor, non-blocking: a `Not-cherry-picked-because:` footer on the six bin/chromedriver commits would explain the cherry-pick check warnings.

Used an LLM to help with the review.
