From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Fri, 10 Nov 2017 20:09:47 +0000
Message-ID: <31263.c343573615@nixpkgs.nixlore.dev>
In-Reply-To: <31263@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-343573615
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra The problem is that we don't have _any_ directory that is not searched for libraries by default (for the sake of purity), so `/usr/lib` won't help too. The other possible way of solving this would be to enable `ld-nix.so.cache` and rebuild it on each entry into FHS chrootenv but it would be too slow...
