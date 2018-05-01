From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling LLVM fails because llvm-tblgen must be run.
Date: Tue, 01 May 2018 16:47:49 +0000
Message-ID: <39170.c385720819@nixpkgs.nixlore.dev>
In-Reply-To: <39170@nixpkgs.nixlore.dev>
References: <39170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39170#issuecomment-385720819
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up getting around this by just passing in the host's LLVM and depending on it when `buildPlatform != targetPlatform`.

@dtzWill is it really that bad to depend on the host's complete LLVM? It'll typically be in the binary cache, right?
