From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP zathura: Enable synctex support
Date: Fri, 10 Jun 2016 14:36:38 +0000
Message-ID: <15984.c225199505@nixpkgs.nixlore.dev>
In-Reply-To: <15984@nixpkgs.nixlore.dev>
References: <15984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15984#issuecomment-225199505
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged, thanks! One thing that I've changed is pass `texlive.bin.core` by itself, not in list, to `lib.optional`. `optional` is defined like this (in Haskell-like language):

```
optional :: Bool -> a -> [a]
optional False _ = []
optional True a = [a]
```

So additional list encasing is not needed. When you need to make several items optional, use `optionals`:

```
optionals :: Bool -> [a] -> [a]
optionals False _ = []
optionals True as = as
```
