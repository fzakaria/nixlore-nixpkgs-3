From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcjs-dom: Add overrides
Date: Wed, 16 Nov 2016 19:24:24 +0000
Message-ID: <20474.c261045235@nixpkgs.nixlore.dev>
In-Reply-To: <20474@nixpkgs.nixlore.dev>
References: <20474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20474#issuecomment-261045235
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TravisWhitaker OK cool. Probably the `libraryHaskellDepends` of `ghcjs-dom` will still need to be overridden.

Do you know why `isLibrary = true` is required? If it's not there, `ghcjs` can't find the dependency. I found that I also needed to add it to `old-locale`.
