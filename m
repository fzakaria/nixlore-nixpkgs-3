From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Refactor Agda build support
Date: Sat, 09 May 2015 04:39:26 +0000
Message-ID: <7769.c100426495@nixpkgs.nixlore.dev>
In-Reply-To: <7769@nixpkgs.nixlore.dev>
References: <7769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7769#issuecomment-100426495
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First 2 commits OK.

The last commit I'm not sure about. For example, I used `agda --latex` manually many times (after running `eval "$configurePhase"` and that's what my `Makefile`s end up calling. Is there a good reason to not use a wrapper? Most tools expect that they are able to call `agda`.

 The reason for wrapper it being in `configurePhase` is so we can still get at the underlying Agda binary if we want to.
