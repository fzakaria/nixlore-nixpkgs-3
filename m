From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] vimUtils.vimrcFile: Backport fix packpath order
Date: Sun, 10 May 2020 21:00:10 +0000
Message-ID: <87543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87543
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is the backport of #78385. The comments of that PR said it should be backported. Sadly that never happened.

This broke e.g. haskell-vim syntax-highlighting when people upgraded from 19.09 to 20.03.
See: https://github.com/neovimhaskell/haskell-vim/issues/111

My guess is that the problem was introduced into master around 8dccb59bacef6ae1abc2725955aa3296c6160d2a from january. I could be wrong about that, but it definitely worked on 19.09.

So this was broken only for a few weeks. Sadly exactly when the branch-off happened.

@Mic92 @megheaiulian @jonringer

cc: @emptyflask

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87543
base-commit: 9399cc72e6d287736077335dddc1d7c79d58f79a
