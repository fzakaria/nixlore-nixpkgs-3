From: "psychon" <psychon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome: Remove $LD_LIBRARY_PATH handling
Date: Sun, 04 Feb 2018 09:00:56 +0000
Message-ID: <34259.c362891619@nixpkgs.nixlore.dev>
In-Reply-To: <34259@nixpkgs.nixlore.dev>
References: <34259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34259#issuecomment-362891619
X-GitHub-Login: psychon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sigh. It worked because awesome is linked against `libcairo.so.2`, so the full path into the store is embedded into the binary. While building awesome, when trying to use cairo through lgi, the library is not yet loaded and due to the way lgi currently works, it falls back to `dlopen("libcairo.so.2")`, i.e. without an absolute path. This only works if the library is already loaded.

Pull request coming in that reorders some code in lgi to make this work....
