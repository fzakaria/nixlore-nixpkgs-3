From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Use options `apply` function even if no values are defined
Date: Fri, 09 Aug 2019 23:24:14 +0000
Message-ID: <66407.c520093985@nixpkgs.nixlore.dev>
In-Reply-To: <66407@nixpkgs.nixlore.dev>
References: <66407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66407#issuecomment-520093985
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix proof to eliminate any doubt of this breaking anything :)

Proof of backwards-compatibility: If `value` succeeded evaluation before, it still evaluates after, and to the same value:

Let's look at the old definition:
```nix
if !res.isDefined then
  throw "The option `${showOption loc}' is used but not defined."
else if opt ? apply then
  opt.apply res.mergedValue
else
  res.mergedValue
```

Since we can assume that it succeeded before, the first case can't happen, so `res.isDefined == true`. Thus the result of this under this assumption is
```nix
if opt ? apply then
  opt.apply res.mergedValue
else
  res.mergedValue
```

Now let's show that with `res.isDefined == true`, the new code also evaluates to that. The new definition is
```nix
let
  valueDefined = if res.isDefined then res.mergedValue else
    throw "The option `${showOption loc}' is used but not defined.";
in
  if opt ? apply then opt.apply valueDefined else valueDefined
```

Insert the value `true` of `res.isDefined` and apply evaluate the `if` clause:
```nix
let
  valueDefined = res.mergedValue;
in
  if opt ? apply then opt.apply valueDefined else valueDefined
```

Inline:
```nix
if opt ? apply then
  opt.apply res.mergedValue
else
  res.mergedValue
```

Which is the same as before. QED
