From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add generated documentation for library functions
Date: Mon, 29 Oct 2018 09:31:18 +0000
Message-ID: <49275.c433842947@nixpkgs.nixlore.dev>
In-Reply-To: <49275@nixpkgs.nixlore.dev>
References: <49275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49275#issuecomment-433842947
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Before merging the generated docs, I'd like to do a rendered display for people to look at.

Oh, I forgot to mention this - I publish [rendered docs here](https://storage.googleapis.com/files.tazj.in/nixdoc/manual.html#sec-functions-library-debug) at the moment.

----

> split this in to two PRs: one for the .nix file updates, and one for the generated docs

Works for me. I'd make a new PR for the `.nix` updates and extract them out of this one. I'd keep this as the PR for docs generation in `master`.

For the 18.09 PR I suppose the steps are something like:

1. Check out `18.09` branch.
2. Generate docs in there.
3. PR to that branch.

Correct? Or is that branch no longer in use?

---

> Ideally the "update generated docs" step would be a make target in the Makefile, not called by default.

Lets do this as the next step, we can discuss a little bit what the best workflow is but for now I just want to get Some Docs :tm: in.
