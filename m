From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: remove local-fs.target, which was accidentially added to systemd 243
Date: Mon, 23 Sep 2019 10:21:45 +0000
Message-ID: <69253.c534041006@nixpkgs.nixlore.dev>
In-Reply-To: <69253@nixpkgs.nixlore.dev>
References: <69253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69253#issuecomment-534041006
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW I disagree with this:

> systemd: don't use a custom repo anymore, but apply patches on top of systemd's sources
    
> Keeping a custom branch and cherry-picking patches on top of vanilla systemd has proven to be error-prone and hard to sync far too often.

Git is a much better patch manager than manually applying patches in Nixpkgs. Doing a git rebase is much easier than manually unpacking the latest upstream sources, applying the patches, fixing the conflicts and regenerating the patches.
