From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: init at 12.1
Date: Sat, 21 Apr 2018 16:54:56 +0000
Message-ID: <39295.c383312430@nixpkgs.nixlore.dev>
In-Reply-To: <39295@nixpkgs.nixlore.dev>
References: <39295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39295#issuecomment-383312430
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the problem is that the nano wallet is forcing static libraries: https://github.com/nanocurrency/raiblocks/blob/V12.1/CMakeLists.txt#L122

I'll try patching that line and see if I can then set `Boost_USE_STATIC_LIBS` to `OFF`.
