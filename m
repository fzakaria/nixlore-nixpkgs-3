From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Remove .dir-locals.el
Date: Wed, 10 Oct 2018 13:05:41 +0000
Message-ID: <48157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48157
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This file has been excruciatingly annoying to me. I don't personally want to save those dir-locals as trusted in my emacs config. So now every buffer I open prompts me "Do you really want to apply it?" This includes magit, which operates by opening buffers extremely frequently. Frankly, I think anyone who wants the behavior of this file should add it to their worktree themselves. I have to keep it deleted, which causes many git commands to fail because of unstaged changes, whereas *adding* the file to your worktree makes it untracked and git will basically never complain about it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48157
base-commit: 20249caf14e38ff1b93245821341184dbc50ca36
