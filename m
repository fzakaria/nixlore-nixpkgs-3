From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: fix php plugin build
Date: Sun, 05 Aug 2018 12:42:13 +0000
Message-ID: <33420.c410517752@nixpkgs.nixlore.dev>
In-Reply-To: <33420@nixpkgs.nixlore.dev>
References: <33420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33420#issuecomment-410517752
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up on the "failed to connect to the database" error after mysqlnd is now the default (#44117): The solution is to set the host to 127.0.0.1 instead of localhost. This is apparently a Symfony (the php framework) issue because other applications like gogs work fine.
