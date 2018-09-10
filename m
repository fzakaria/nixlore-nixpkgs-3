From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules: add callCabal2nixWithOptions.
Date: Mon, 10 Sep 2018 15:18:40 +0000
Message-ID: <44424.c419951274@nixpkgs.nixlore.dev>
In-Reply-To: <44424@nixpkgs.nixlore.dev>
References: <44424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44424#issuecomment-419951274
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb I agree we should bite the bullet and I also think we should backport this to `release-18.09`.

With regards to your point about the argset argument, do you mean something like:

```
callCabal2nixWithOptions = name: src: { extraCabal2nixOptions ? "" }: args: ...
```
