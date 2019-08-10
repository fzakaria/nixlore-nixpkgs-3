From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Sat, 10 Aug 2019 13:25:12 +0000
Message-ID: <61438.c520148824@nixpkgs.nixlore.dev>
In-Reply-To: <61438@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#issuecomment-520148824
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hehe yeah, I kind of hate to do it, but it's better for the long-term quality of nixpkgs, since people learn from it and can do better PR's from the start in the future

That said, I have another complaint: The commit ordering needs to be adjusted, because in the current ordering, `thrift-0_10` is used in the second commit, when it's only introduced in the 5th one (meaning scylladb will fail to even evaluate in the second commit).

So the ordering should be something like
- maintainer-list
- libsystemtap, thrift and antlr
- scylladb
