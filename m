From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fribidi: update source
Date: Fri, 15 Dec 2017 23:57:18 +0000
Message-ID: <32725.c352140858@nixpkgs.nixlore.dev>
In-Reply-To: <32725@nixpkgs.nixlore.dev>
References: <32725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32725#issuecomment-352140858
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `fribidi` uses `glib` only for tests, and the only reason it enters closure is due to `lib/libfribidi.la` file:
```
# Libraries that this one depends upon.
dependency_libs=' -L/nix/store/4bxgkmmn720w0jikk5sryd9w03wrgyb8-glib-2.54.2/lib -L/nix/store/8xvn6rvlz70n3hwqfr8l5sn1p9l6sqwr-pcre-8.41/lib /nix/store/4bxgkmmn720w0jikk5sryd9w03wrgyb8-glib-2.54.2/lib/libglib-2.0.la /nix/store/8xvn6rvlz70n3hwqfr8l5sn1p9l6sqwr-pcre-8.41/lib/libpcre.la -lpthread'
```
I'll remove the dependency and add a comment saying that it is not needed.
