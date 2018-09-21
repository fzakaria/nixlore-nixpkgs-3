From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdupes: 1.10.2 -> 1.10.4
Date: Fri, 21 Sep 2018 00:42:11 +0000
Message-ID: <47040.c423377947@nixpkgs.nixlore.dev>
In-Reply-To: <47040@nixpkgs.nixlore.dev>
References: <47040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47040#issuecomment-423377947
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that
```
$ nix-prefetch-url -A jdupes.src
```
does not compute the hash correctly because of `extraPostFetch = "rm -r $out/testdir";` in `src`. Maybe it is a bug.
