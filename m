From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] Darwin misc. fixes
Date: Mon, 15 Aug 2016 16:47:32 +0000
Message-ID: <17685.c239856731@nixpkgs.nixlore.dev>
In-Reply-To: <17685@nixpkgs.nixlore.dev>
References: <17685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17685#issuecomment-239856731
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg The one thing I'd warn of with that is sometime Makefiles will set CC to something weird like `gcc -pthread`. Changing that to just "$(CC)" will break. In that case, we can't really just overwrite every makefile through makeFlags. It really should be up to the makefile to use the "?=" notation to set correct default for CC.
