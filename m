From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: remove darwin hack
Date: Sun, 28 Jul 2019 17:20:07 +0000
Message-ID: <65495.c515779822@nixpkgs.nixlore.dev>
In-Reply-To: <65495@nixpkgs.nixlore.dev>
References: <65495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65495#issuecomment-515779822
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope that does *not* work, CoreFoundation and the symbol is still needed, it's just that #63381 removed the need for the manual cflags (due to pulling in the setuphook that previously was cf-private).
