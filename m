From: "lunaris" <lunaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Tue, 25 May 2021 14:39:51 +0000
Message-ID: <61575.c847926901@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-847926901
X-GitHub-Login: lunaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lunaris/minirepo is a bit old now but should still work and shows pretty much all the tricks we pull to build GHC and a Stackage set in Bazel, including C-level library linking for common cases.

_Disclaimer: We are still on 8.6.5. I've tried and failed moving to 8.8.*, 8.10.* and 8.12.* -- while I can get GHC to build, it segfaults when compiling our repository. These could be real GHC bugs, but I suspect have something to do with the fact our GHC is linked with Musl and/or the size of our repository. I'd be interested to here if others got it working with later GHC versions._
