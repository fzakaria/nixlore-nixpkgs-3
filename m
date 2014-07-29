From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Made fetchgit with leaveDotGit deterministic
Date: Tue, 29 Jul 2014 14:25:17 +0000
Message-ID: <3392.c50482694@nixpkgs.nixlore.dev>
In-Reply-To: <3392@nixpkgs.nixlore.dev>
References: <3392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3392#issuecomment-50482694
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be more precise about the possible side-effects: removing .git/index means that for git, the index is empty (ie, all files where unstaged). This might be a problem in some situations, and I'll have to study it a little more.

However, nobody uses leaveDotGit in nixpkgs, so it shouldn't break anything.
