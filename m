From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: disable tests on darwin
Date: Fri, 26 Apr 2019 23:06:13 +0000
Message-ID: <60193.c487227481@nixpkgs.nixlore.dev>
In-Reply-To: <60193@nixpkgs.nixlore.dev>
References: <60193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60193#issuecomment-487227481
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The length of paths for unix sockets is also limited to 104 characters, this can sometimes cause problems for tests since the default $TMPDIR on darwin has a pretty long prefix.
