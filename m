From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Xmobar 0.22
Date: Sat, 11 Oct 2014 16:02:14 +0000
Message-ID: <4473.c58754391@nixpkgs.nixlore.dev>
In-Reply-To: <4473@nixpkgs.nixlore.dev>
References: <4473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4473#issuecomment-58754391
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overriding the mtl version here is fine because `xmobar` is an executable, not a library, so there's no danger of inadvertedly mixing different versions of the mtl into the same binary.

It does feel like a poor decision by upstream to require a version of mtl that no production GHC supports, though, because we can no longer run the test suite. :-(
