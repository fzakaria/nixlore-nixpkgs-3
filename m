From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: envForPackages (hs: with hs; [A B]) should contain all dependencies of A and B, but not A, B themselves
Date: Tue, 28 Feb 2017 23:05:30 +0000
Message-ID: <23023.c283190545@nixpkgs.nixlore.dev>
In-Reply-To: <23023@nixpkgs.nixlore.dev>
References: <23023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23023#issuecomment-283190545
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess what @chpatrick needs is to be able to create an environment in which all the dependencies of A and B are available except for A and B themselves. The problem with:

```nix
ghcWithPackages (hs: with hs; [A B])
```

is that it will also make A and B available. I guess this makes it problematic to work on these packages. @chpatrick is my understanding of your problem correct?

The idea behind:

```nix
envForPackages (hs: with hs; [A B])
```

is that it will make all the dependencies of A and B available except for A and B themselves.
