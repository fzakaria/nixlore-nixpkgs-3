From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] znc: add configure options
Date: Sat, 27 Oct 2018 18:39:53 +0000
Message-ID: <48683.c433645121@nixpkgs.nixlore.dev>
In-Reply-To: <48683@nixpkgs.nixlore.dev>
References: <48683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48683#issuecomment-433645121
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what's happening is: if built with zlib then `znc-buildmod` will pass `-lz` but zlib is not in the include path. It fails with zlib but could have been another lib.
Conclusion is we need `zncModules` build inputs to match `znc`'s because that is znc-buildmod expectations.

I'll retry a bot build once the checks are green.
