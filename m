From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Pass --build --host on non-arm
Date: Sun, 20 Aug 2017 17:17:56 +0000
Message-ID: <28374.c323598669@nixpkgs.nixlore.dev>
In-Reply-To: <28374@nixpkgs.nixlore.dev>
References: <28374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28374#issuecomment-323598669
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right in that there's no benefit in terms of the actual built derivation. But I do believe are maintainability benefits, which I attempted to lay out in https://github.com/NixOS/nixpkgs/issues/21471.

Basically, I want to excise as few code paths as possible---doing so by always falling back on the general case which is cross compilation. Assuming native builds will always be better tested---a reasonable assumption---having the less-tested cross ones differ as little as possible should minimize breakage. Also, I hope it will also reduce complexity---packages' build systems won't change, but we can just remove native-only code paths we won't use (like passing different subsets of `--build` `--host` and `--target` vs all 3 always).

https://github.com/NixOS/nixpkgs/issues/28325 is another instance of the same philosophy. As documented https://github.com/NixOS/nixpkgs/issues/21191, putting binaries that won't on the PATH breaks many cross builds, so we need to keep `buildInputs` off it for cross builds, at least. For consistency then, I want to keep it off in all cases. Here, the maintenance argument should be most concrete: right now `buildInputs` and `nativeBuiltInputs` behave identically for native builds---so your average contributor that only reads the manual in response to running into specific problems is unlikely to get it right. With the PATH change, along with say limiting the `allowedRequsites` to the `buildInputs` closure, they'll be *prevented* from getting it wrong.

One could argue this sounds nice in theory, but I'm basically holding native builds hostage with these sorts of changes. That's true, but the dealing with the breakage of changing these core packages is a one-time cost, but the resulting easier maintenance is ongoing.
