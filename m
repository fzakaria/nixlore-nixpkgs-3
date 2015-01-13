From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix haskell-ng on darwin
Date: Tue, 13 Jan 2015 23:31:51 +0000
Message-ID: <5746.c69842871@nixpkgs.nixlore.dev>
In-Reply-To: <5746@nixpkgs.nixlore.dev>
References: <5746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5746#issuecomment-69842871
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti ok, instead of trying to integrate cpphs into the actual ghc build, I borrowed the old gcc-clang-wrapper (which just translates the cpp flags older ghc's issue into flags that the newer clang on darwin can understand). We're back to bootstrapping 784 with the same compiler on darwin and linux.
