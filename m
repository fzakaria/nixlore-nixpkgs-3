From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] comby: init at 0.12.1
Date: Sat, 13 Feb 2021 10:51:15 +0000
Message-ID: <76828.c778598942@nixpkgs.nixlore.dev>
In-Reply-To: <76828@nixpkgs.nixlore.dev>
References: <76828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76828#issuecomment-778598942
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased it onto master and fixed a few things:

- Rename the patch file to diff
- Enable `useDune2 = true` because that's apparently required now.

And because comby depends on a few custom dependencies we need to either push upstream to upstream their forked dependency changes or patch/package those (see https://github.com/comby-tools/comby/blob/master/comby.opam):

- [x] mparser-comby: I temporarily added a new file for this
- [ ] patdiff: Requires a different branch that doesn't cleanly merge with upstream, so I can't create a patch file (https://github.com/rvantonder/patdiff.git#0.13.0-patch-compatible-diffs)
- [ ] hack_parallel: Not sure if this is the correct version
- [ ] bisect_ppx: Not sure if this causes issues
- [ ] camlzip: Not sure if this causes issues
