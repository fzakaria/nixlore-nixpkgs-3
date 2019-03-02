From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] haskell: try to fix #41340
Date: Sat, 02 Mar 2019 17:02:53 +0000
Message-ID: <56608.c468938805@nixpkgs.nixlore.dev>
In-Reply-To: <56608@nixpkgs.nixlore.dev>
References: <56608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56608#issuecomment-468938805
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For clarification, this cannot fundamentally fix the problem inherent in GCC's linker I describe in https://github.com/NixOS/nixpkgs/issues/41340#issue-328314322 (which is that the amount of flags you can pass to GCC must not exceed 128 KB; which means that if you have 1000 Haskell dependencies ala `/nix/store/abj3z3bpiipa8h21dmlc5hjf0jbgpn89-utf8-string-1.0.1.1/lib/ghc-8.2.2/utf8-string-1.0.1.1/libHSutf8-string-1.0.1.1-7sQ7eR5H5ED7poickls5aO.a`, you exceed it), can it?

If that is correct, reducing flags is still very useful for project that are somewhere below this upper bound; could you put a rough number estimate on how many flags we save with this PR?
