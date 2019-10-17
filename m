From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome: Make sure it compiles with luajit
Date: Thu, 17 Oct 2019 18:25:10 +0000
Message-ID: <71292.c543302067@nixpkgs.nixlore.dev>
In-Reply-To: <71292@nixpkgs.nixlore.dev>
References: <71292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71292#issuecomment-543302067
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like the best way to do this would be to pass as buildInput a luaEnv equal to `lua.withPackages(p: with p; [ lgi ... ])` (and remove the `with luaPackages`)
