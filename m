From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages wrapper does not work with ghc-8.10.1
Date: Fri, 17 Apr 2020 15:25:57 +0000
Message-ID: <79441.c615308216@nixpkgs.nixlore.dev>
In-Reply-To: <79441@nixpkgs.nixlore.dev>
References: <79441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79441#issuecomment-615308216
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened PR #85446 which does the simplest thing: `rm` the old package symlink database and let `ghc-pkg recache` rebuild it.
