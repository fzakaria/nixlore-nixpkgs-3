From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchGit` requires `git` as runtime dependency
Date: Thu, 13 Sep 2018 13:44:38 +0000
Message-ID: <46603.c421012075@nixpkgs.nixlore.dev>
In-Reply-To: <46603@nixpkgs.nixlore.dev>
References: <46603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46603#issuecomment-421012075
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intentional. `git` is not a hard dependency since it's only needed if you use `fetchGit`. Since Git is a sizeable dependency, we don't want to pull it in unconditionally. (Likewise for Mercurial).
