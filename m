From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Basename of current directory goes into derivation
Date: Mon, 03 Apr 2017 00:25:07 +0000
Message-ID: <24575.c291025970@nixpkgs.nixlore.dev>
In-Reply-To: <24575@nixpkgs.nixlore.dev>
References: <24575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24575#issuecomment-291025970
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, it's actually `filterSource`'s fault: [the basename is used here](https://github.com/NixOS/nix/blob/3ecb09a40a8500d1052b087295b589ca4856fd7a/src/libexpr/primops.cc#L1072)

```c++
static void prim_filterSource(EvalState & state, const Pos & pos, Value * * args, Value & v)
{
    ...
    Path dstPath = settings.readOnlyMode
        ? state.store->computeStorePathForPath(path, true, htSHA256, filter).first
        : state.store->addToStore(baseNameOf(path), path, true, htSHA256, filter, state.repair);
```
