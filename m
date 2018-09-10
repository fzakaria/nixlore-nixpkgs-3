From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules: add callCabal2nixWithOptions.
Date: Mon, 10 Sep 2018 15:20:56 +0000
Message-ID: <44424.c419952103@nixpkgs.nixlore.dev>
In-Reply-To: <44424@nixpkgs.nixlore.dev>
References: <44424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44424#issuecomment-419952103
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk I was actually considering

```
callCabal2nixWithOptions = { name, src, args, extraCabal2nixOptions ? "" }: ...
```

This way it becomes a uniform invocation no matter what we add in the future. But if it's too radical a change, I don't feel strongly about it. I just thought it could help future-proof a bit.
