From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.cc-wrapper: skip known-broken sanitizer cases
Date: Mon, 04 Jun 2018 03:21:12 +0000
Message-ID: <41284.c394224225@nixpkgs.nixlore.dev>
In-Reply-To: <41284@nixpkgs.nixlore.dev>
References: <41284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41284#issuecomment-394224225
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the test is doing its job and identifying that asan is broken under that configuration, perhaps (but not necessarily) due to changes introduced by #41065. In particular, runtime libraries that at least on linux are provided by compiler-rt aren't being found, though it appears to be looking in at least approximately the right place. The output of `find -L /nix/store/wdiibxx7221iiv8cdgdafgbmkvb58bw9-clang-wrapper-6.0.0/resource-root/` would be interesting. I don't have a darwin machine to test on myself.
