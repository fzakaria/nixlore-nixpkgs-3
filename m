From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Executables built by GHC 7.8.2 need to have DYLD_LIBRARY_PATH set in a wrapper
Date: Sat, 24 May 2014 20:05:24 +0000
Message-ID: <2488.c44098427@nixpkgs.nixlore.dev>
In-Reply-To: <2488@nixpkgs.nixlore.dev>
References: <2488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2488#issuecomment-44098427
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that would work.  The alternative is to use `install_name_tool` to edit every library and executable generated from cabal to rewrite @rpath into an explicit path reference to the specified dependency.
