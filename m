From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.loeOf: treat <elem> as [<elem>]
Date: Fri, 21 Oct 2016 04:24:41 +0000
Message-ID: <19670.c255290594@nixpkgs.nixlore.dev>
In-Reply-To: <19670@nixpkgs.nixlore.dev>
References: <19670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19670#issuecomment-255290594
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this PR just turn loeOf into a listOf where you can set a single value without using singleton?

Basically yes.

Since the conversion is always done, if one code site defined a single value, a second value can now be merged. Previously this resulted in an exception:
(caller 1 is evaluated before caller 2)

```
caller 1: var = "x";
caller 2: var = "y";
ERROR: option defined multiple times
caller 1: var = "x";
caller 2: var = ["y"];
ERROR: option defined multiple times
caller 1: var = ["x"];
caller 2: var = "y";
ERROR: value is a string while a list was expected
caller 1: var = ["x"];
caller 2: var = ["y"];
RESULT: ["x" "y"]
```

(the error is dependent on evaluation order)

With this change all 4 options are valid and return `["x" "y"]`
