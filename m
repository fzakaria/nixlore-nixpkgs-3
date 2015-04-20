From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add jaaa: JACK and ALSA Audio Analyser
Date: Mon, 20 Apr 2015 20:11:12 +0000
Message-ID: <7436.c94556306@nixpkgs.nixlore.dev>
In-Reply-To: <7436@nixpkgs.nixlore.dev>
References: <7436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7436#issuecomment-94556306
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder why libclthreads and libclxclient in #7361 are different, but replacing

```
sed -e "s@lib$(SUFFIX)@lib@" -i Makefile
```

with

```
sed -e "s@SUFFIX :=.*@SUFFIX =@" -i Makefile
```

in both places is also enough to fix the build here.
