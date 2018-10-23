From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] particl-core: 0.16.2.0 -> 0.17.0.2
Date: Tue, 23 Oct 2018 16:13:24 +0000
Message-ID: <48836.c432314270@nixpkgs.nixlore.dev>
In-Reply-To: <48836@nixpkgs.nixlore.dev>
References: <48836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48836#issuecomment-432314270
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg timeouts (like you see in #46760)  and hydra timeouts are two different things. Most builds that time out on ofborg will succeed on hydra, so usually if a build times out on ofborg we merge anyway and see what happens on hydra.  I do not see any recent _hydra_ timeouts for `particl-core`, so there's no urgent need to speed it up.

But what you can try is `enableParallelBuilding = true;`. It doesn't work with all packages, but if it does, it speeds up the build by using all available CPU cores (currently this is only built on one core).
