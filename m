From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-wrapper: fix icon linking
Date: Sat, 21 Apr 2018 23:20:03 +0000
Message-ID: <39315.c383340787@nixpkgs.nixlore.dev>
In-Reply-To: <39315@nixpkgs.nixlore.dev>
References: <39315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39315#issuecomment-383340787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39315&attempt_id=5f934223-cb5a-4324-a0e2-dfe93dfbeeb5)

Attempted: firefox-esr, firefox

Partial log (click to expand)
```
4393 |     let name = unsafe { Atom::from((&*name)) };
     |                                    ^^^^^^^^ help: remove these parentheses
     |
     = note: #[warn(unused_parens)] on by default

   Compiling gkrust-shared v0.1.0 (file:///build/mozilla-release-239e434d6d2b8e1e2b697c3416d1e96d48fe98e5/toolkit/library/rust/shared)
   Compiling gkrust v0.1.0 (file:///build/mozilla-release-239e434d6d2b8e1e2b697c3416d1e96d48fe98e5/toolkit/library/rust)
building of '/nix/store/aygvm68grdm09d5xn6rs8wx2svdjzg8i-firefox-unwrapped-59.0.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/hn0r5abm58m19fgsj7b2cm8nih34x54l-firefox-59.0.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/hn0r5abm58m19fgsj7b2cm8nih34x54l-firefox-59.0.2.drv' failed
```
