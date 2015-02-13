From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [GHC 7.10.1-RC2] shake and vector-algorithms test suites hang
Date: Fri, 13 Feb 2015 14:36:42 +0000
Message-ID: <6259.c74262292@nixpkgs.nixlore.dev>
In-Reply-To: <6259@nixpkgs.nixlore.dev>
References: <6259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6259#issuecomment-74262292
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Compiling Setup.hs with `-threaded` should fix the issue. The problem is that the Cabal library uses the FFI to wait for the test process to finish, and uses a thread to consume the output of the test process (it's passed to a pipe). Without `-threaded`, the FFI call will block the whole program and the pipe consumers never run, therefore filling up the pipe.
