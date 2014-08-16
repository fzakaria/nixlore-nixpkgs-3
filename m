From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mark ghc-heap-view/ghc-vis as broken on 7.8.3
Date: Sat, 16 Aug 2014 11:26:09 +0000
Message-ID: <3622.c52390584@nixpkgs.nixlore.dev>
In-Reply-To: <3622@nixpkgs.nixlore.dev>
References: <3622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3622#issuecomment-52390584
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A compromise could be to disable builds for -vis by adding a hydraPlatforms = none attribute, but not to mark them as broken. This way, anyone trying to build the package will get a useful error message that  says that one of the dependencies of this package is broken, but not the package itself per se.
