From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM 3.8 fails to build on OS X 10.11
Date: Thu, 05 May 2016 22:13:26 +0000
Message-ID: <14542.c217295179@nixpkgs.nixlore.dev>
In-Reply-To: <14542@nixpkgs.nixlore.dev>
References: <14542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14542#issuecomment-217295179
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can get this to build if I update the hashes and replace calls to `os_trace` with `printf` in `sanitizer_mac.cc` in a darwin-only patch. The latter is a horrible hack, but properly fixing it would -- I think -- require updating to a newer OS X DevSDK. I am not sure how much of an issue that would be in terms of dropping support for older OS X host systems (I do not know if it would be an issue at all, to be honest).

I can open a PR with the `printf` hack if other people are interested in using LLVM- and clang-3.8 on OS X. Switching to the new SDK is a somewhat bigger job that we should perhaps track in a separate Issue or PR.

It also turns out that llvm_38 for linux is in the hydra cache despite the hashes apparently being incorrect. I do not know how to interpret that reality (thanks to @obadz for letting me know about this weirdness).

While I can run clang_38 in nix-shell, I am currently unable to install it into my darwin user environment due to this error,

```
$ nix-env -iA nixpkgs.clang_38
installing ‘clang-wrapper-3.8.0’
building path(s) ‘/nix/store/dj78g0i2w5z39wfaz5x2yd61y6lmdx2b-user-environment’
Wide character in die at /nix/store/64jc9gd2rkbgdb4yjx3nrgc91bpjj5ky-buildenv.pl line 87.
error creating link ‘/nix/store/dj78g0i2w5z39wfaz5x2yd61y6lmdx2b-user-environment/share’: File exists at /nix/store/64jc9gd2rkbgdb4yjx3nrgc91bpjj5ky-buildenv.pl line 87.
builder for ‘/nix/store/c7bjx2q5r79f77g9fr00pjf63zhh4fx9-user-environment.drv’ failed with exit code 17
error: build of ‘/nix/store/c7bjx2q5r79f77g9fr00pjf63zhh4fx9-user-environment.drv’ failed
```

Which looks a bit like https://github.com/NixOS/nix/issues/468

_cc_ @copumpkin @shlevy
