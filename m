From: "robashton" <robashton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libX11 dev-dependency in intel-media-driver causes runtime problems
Date: Mon, 11 Nov 2019 18:27:38 +0000
Message-ID: <73236.c552558432@nixpkgs.nixlore.dev>
In-Reply-To: <73236@nixpkgs.nixlore.dev>
References: <73236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73236#issuecomment-552558432
X-GitHub-Login: robashton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So - I guess we're out of "Bug" and more into "What is our expected behaviour/usage" here.

I can get code that uses the driver working, if I add libX11 as a dependency to my nix-shell *and* add it to LD_LIBRARY_PATH (taking advantage of the fact that it's in CMAKE_LIBRARY_PATH).

Nowhere does ldd tell me that any of the X libraries are a dependency, or no doubt they'd be munged with absolute paths too - I guess there is a canonical way of dealing with these transitive dynamic dependencies that I'll find or somebody will explain to me in due course..
