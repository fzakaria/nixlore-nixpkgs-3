From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: don't execute check-meta.nix 15,000 times (backport)
Date: Thu, 11 Jul 2019 08:39:12 +0000
Message-ID: <59336.c510390262@nixpkgs.nixlore.dev>
In-Reply-To: <59336@nixpkgs.nixlore.dev>
References: <59336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59336#issuecomment-510390262
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
-:/home/craig/nixpkgs/pkgs/stdenv/generic/check-meta.nix:4:1 7545
+:/home/craig/nixpkgs/pkgs/stdenv/generic/check-meta.nix:4:1 154
...
-mutuallyExclusive:/home/craig/nixpkgs/lib/lists.nix:658:23 7545
-mutuallyExclusive:/home/craig/nixpkgs/lib/lists.nix:658:26 7545
+mutuallyExclusive:/home/craig/nixpkgs/lib/lists.nix:658:23 154
+mutuallyExclusive:/home/craig/nixpkgs/lib/lists.nix:658:26 154
...
-onlyLicenses:/home/craig/nixpkgs/pkgs/stdenv/generic/check-meta.nix:21:18 15090
+onlyLicenses:/home/craig/nixpkgs/pkgs/stdenv/generic/check-meta.nix:21:18 308
```
```diff
-  "cpuTime": 4.73095,
+  "cpuTime": 4.55491,
...
   "primops": {
-    "scopedImport": 12214,
+    "scopedImport": 4823,
```

```
$ nix-env -f /home/craig/.cache/nix-review/pr-59336-1/nixpkgs -qaP --xml --out-path --show-trace --meta
Nothing changed
https://github.com/NixOS/nixpkgs/pull/59336
No packages were successfully build, skip nix-shell
```

LGTM. Any reason not to merge? @Ericson2314 @matthewbauer
