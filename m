From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow specifying interface for default gateway
Date: Sun, 15 Jan 2017 20:12:20 +0000
Message-ID: <21875.c272720239@nixpkgs.nixlore.dev>
In-Reply-To: <21875@nixpkgs.nixlore.dev>
References: <21875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21875#issuecomment-272720239
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I think we can greatly improve error handling if define `check` as:

```
  check = val:
    let coerceResult = builtins.tryEval (finalType.check (coerceFunc val));
    in finalType.check val || (coerceType.check val && coerceResult.success && coerceResult.value);
```

This should catch nearly all misbehaving coercion functions, presenting them as type errors. It can be a bit expensive however, requiring two `coerceFunc` calls (in `check` and in `merge` later). We can, on the other hand, omit `assert` from `merge`. What do you think?
