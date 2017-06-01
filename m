From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: 1.15.0 -> 1.17.0
Date: Thu, 01 Jun 2017 08:35:01 +0000
Message-ID: <26275.c305427629@nixpkgs.nixlore.dev>
In-Reply-To: <26275@nixpkgs.nixlore.dev>
References: <26275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26275#issuecomment-305427629
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I've addressed all the code issues. Mainly what's needed now is re-enabling tests. I tried it and got at least one failure, which looks like it's probably some upstream test issue that should just be disabled

```
error: this feature has been stable since 1.17.0. Attribute no longer needed
  --> src/tools/compiletest/src/main.rs:15:12
   |
15 | #![feature(static_in_const)]
   |            ^^^^^^^^^^^^^^^
   |
   = note: #[deny(stable_features)] implied by #[deny(warnings)]
note: lint level defined here
  --> src/tools/compiletest/src/main.rs:19:9
   |
19 | #![deny(warnings)]
   |         ^^^^^^^^

error: aborting due to previous error

error: Could not compile `compiletest`.
```

However, I don't want to spend an hour+ rebuilding to find each failing test. Can anyone recommend a better workflow than rebuilding the full nix expression each time (I'm using `nix-shell -p rustc`)?
