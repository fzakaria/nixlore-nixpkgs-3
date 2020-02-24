From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gambit should use the gcc it was compiled with
Date: Mon, 24 Feb 2020 15:46:54 +0000
Message-ID: <78921.c590394260@nixpkgs.nixlore.dev>
In-Reply-To: <78921@nixpkgs.nixlore.dev>
References: <78921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78921#issuecomment-590394260
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm coincidentally working on resolving some similar issues with this derivation - namely OpenSSL lib path is hard-coded to some random place, and not `${openssl}/lib`.  (I'm also working on getting it configured properly for Mac OS.)

@fare On MacOS, it should use clang.  Looking at your commit, it should be `export CC="$(command -v $CC)", I think.
