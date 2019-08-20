From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libressl: build libcrypto with noexecstack
Date: Tue, 20 Aug 2019 22:23:35 +0000
Message-ID: <66454.c523218296@nixpkgs.nixlore.dev>
In-Reply-To: <66454@nixpkgs.nixlore.dev>
References: <66454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66454#issuecomment-523218296
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve added a new commit that uses `CMAKE_C_FLAGS=-DHAVE_GNU_STACK` instead of `NIX_LDFLAGS=-z noexecstack`, and I have confirmed that this also clears the executable stack flag. I don’t know how this affects Darwin. If the extra define is not harmful, I think this is a bit nicer than the conditional LDFLAG, but taking c02b4a1cc8c718d4e6a1ef5fbb547388bb4636df is fine with me too.
