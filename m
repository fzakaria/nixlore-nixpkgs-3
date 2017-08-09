From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc and gdb: fix clang build
Date: Wed, 09 Aug 2017 20:57:51 +0000
Message-ID: <28050.c321379376@nixpkgs.nixlore.dev>
In-Reply-To: <28050@nixpkgs.nixlore.dev>
References: <28050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28050#issuecomment-321379376
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin There's not really much to say, I'm afraid :). If my old commit caused the problems, by process of elimination those new variables probably caused it. 

OTOH https://www.gnu.org/software/make/manual/html_node/Implicit-Variables.html just made me realize my `CPP` definition may be be as orthodox as I thought. But `$CC -E` isn't very nice either as it relies on word splitting. Maybe we should just not define `CPP` after all then?
