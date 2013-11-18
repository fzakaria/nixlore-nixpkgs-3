From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Use propagatedUserEnvPkgs?
Date: Mon, 18 Nov 2013 11:22:14 +0000
Message-ID: <1230.c28690710@nixpkgs.nixlore.dev>
In-Reply-To: <1230@nixpkgs.nixlore.dev>
References: <1230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1230#issuecomment-28690710
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, ghc-wrapper is certainly not useless, and it certainly doesn't install any broken packages. It just doesn't do what you expected it to. The wrapper provides a compiler that knows exactly those packages that are installed in the same profile it itself has been installed in. If that is not what you want, then you should probably use a different solution, such as the `ghcWithPackages` wrapper.
