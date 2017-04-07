From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: add the linkWithGold function to link packages with ld.gold
Date: Fri, 07 Apr 2017 14:14:13 +0000
Message-ID: <24692.c292547912@nixpkgs.nixlore.dev>
In-Reply-To: <24692@nixpkgs.nixlore.dev>
References: <24692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24692#issuecomment-292547912
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 no, I mean I would like to have a function like my `linkWithGold` but then for linking with `lld`. It could be called `linkWithLLD` and work something like:

```
linkWithLLD = drv : appendConfigureFlag drv
    "--with-gcc=clang --with-ld=clang";
```

What is probably missing is that `clang` should be brought in scope.
