From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-pkg: add user libs
Date: Fri, 07 Feb 2014 08:18:47 +0000
Message-ID: <1690.c34415718@nixpkgs.nixlore.dev>
In-Reply-To: <1690@nixpkgs.nixlore.dev>
References: <1690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1690#issuecomment-34415718
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a known deficiency in the `ghc-wrapper` script. Internal packages, i.e. packages that belong to the GHC distribution, don't show up during `ghc-pkg list`. Nonetheless, these packages _do_ exist and they will be found just fine during compilation.
