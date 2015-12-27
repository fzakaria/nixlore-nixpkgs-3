From: "aboseley" <aboseley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flex: disable tests when cross compiling
Date: Sun, 27 Dec 2015 22:34:34 +0000
Message-ID: <11898.c167445400@nixpkgs.nixlore.dev>
In-Reply-To: <11898@nixpkgs.nixlore.dev>
References: <11898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11898#issuecomment-167445400
X-GitHub-Login: aboseley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work.    Someone with a bit more automake foo might correct me but this library uses [BUILT_SOURCES](https://www.gnu.org/software/automake/manual/html_node/Sources.html#Sources)  to generate the 'test' flex headers in the right order.   Unfortunately this target runs even if your not running tests, it gets added to check + all + install targets.
