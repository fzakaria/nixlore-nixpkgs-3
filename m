From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash,readline80: upgrade bash 4 -> 5, init readline80
Date: Wed, 09 Jan 2019 03:59:16 +0000
Message-ID: <53687.c452564093@nixpkgs.nixlore.dev>
In-Reply-To: <53687@nixpkgs.nixlore.dev>
References: <53687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53687#issuecomment-452564093
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it the default, per your suggestion @Mic92 :).

Also looks like my concerns about breakage were warranted, our stdenv's `consumeEntire` seems not to work with this:

```
consumeEntire(): ERROR: Input null bytes, won't process
```

cc stdenv maintainers: @Ericson2314 @matthewbauer
