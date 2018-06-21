From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskell:_make_generic_builder_follow_compiler?= =?utf-8?q?=E2=80=99s_shared_config?=
Date: Thu, 21 Jun 2018 22:04:40 +0000
Message-ID: <42311.c399258012@nixpkgs.nixlore.dev>
In-Reply-To: <42311@nixpkgs.nixlore.dev>
References: <42311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42311#issuecomment-399258012
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
enableSharedLibraries ? (ghc.isGhcjs or false) || stdenv.lib.versionOlder "7.7" ghc.version)
```
is always true today. I gather this is because old GHC didn't support dynamic linking, so that reads "true where possible". If anyone has a custom compiler that doesn't support dynamic linking, they can do `passthru = { enableShared = false; };` just like with the prebuilt ones. If we want to add additional conditions we can do
```
enableSharedLibraries ? ghc.enableShared or false && additionalCondition
```
The point being deduplicating the logic like this doesn't tie our hands.
