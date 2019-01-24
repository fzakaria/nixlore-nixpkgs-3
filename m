From: "k32" <k32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: 3.6.1 -> 3.9.0
Date: Thu, 24 Jan 2019 23:02:56 +0000
Message-ID: <54115.c457391499@nixpkgs.nixlore.dev>
In-Reply-To: <54115@nixpkgs.nixlore.dev>
References: <54115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54115#issuecomment-457391499
X-GitHub-Login: k32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, these errors were caused by not updating hex cache, which is completely useless when building with nix-build. My workaround with unpacking contents of hex packages to `_checkouts` directory prior to running rebar3 seems to work just fine, so I think I'll proceed with changing the rest of the packages to use the same trick. ETA: weekend
