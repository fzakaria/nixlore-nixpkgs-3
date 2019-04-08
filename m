From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Emacs packages update: 2019-04-08
Date: Mon, 08 Apr 2019 23:05:12 +0000
Message-ID: <59153.c481039419@nixpkgs.nixlore.dev>
In-Reply-To: <59153@nixpkgs.nixlore.dev>
References: <59153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59153#issuecomment-481039419
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How exactly it failed for you?

don't remember exactly, it's been some time. something about unstable vs stable and melpa neglecting their Makefile in favor of a Dockerfile

> It took quite some time to run though.

That's mainly because the updater re-runs the elpa builder for producing `archive.json` and `recipes.json`. Also, indexing the recipes takes a bit ..

> The update is potentially non-backward-compatible

we should probably still backport melpa (non - stable) .. when using that, the expectation of stability takes a back-seat to the expectation of recency.
