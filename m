From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: builtins.isFunction returns false on primop and primop-app
Date: Fri, 16 Feb 2018 13:02:40 +0000
Message-ID: <35037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35037
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builtins.isFunction is returning false for primop and primop-app type values.

`builtins.isFunction builtins.isFunction => false`
`builtins.isFunction (builtins.replaceStrings []) => false`

I don't see any value in builtins.isFunction only returning true for non-primop lambdas. Most people would probably expect it to check if something was any kind of lambda.

Here's the cause of the issue:
https://github.com/NixOS/nix/blob/master/src/libexpr/primops.cc#L270-L275
https://github.com/NixOS/nix/blob/master/src/libexpr/primops.cc#L247-L251

Workaround: `isLambda = x: builtins.typeOf x == "lambda";`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35037
