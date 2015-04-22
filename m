From: "Havvy" <Havvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Rustc 1.0.0 beta2
Date: Wed, 22 Apr 2015 03:44:13 +0000
Message-ID: <7511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7511
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This took not one, not two, but three successful builds to make sure it was working.

The first build worked, but because it was missing the proper flag, it was built as a nightly for the source instead of as a beta. This means that `#[feature(...)]` worked without error even though it shouldn't. Technically this affects the old revision too, but since it hasn't gone downstream to 'nixpkgs' or the 'unstable' channel, that shouldn't matter to much.

Then I added the configureFlags change and given my skill level with Nix, it is miraculous this worked the first time without problems. So, why did the build fail? It's because my VM ran out of disk space.

So, the third time, I ran nix-garbage-collect and then built again. It succeeded, and I sent in this PR.

Now, non-fatal, but I did see this a lot:

```
not an ELF executable
/nix/store/ns8vicm74rl50klsjjjy08mslwx2ffzs-rustc-1.0.0-beta.2/share/doc/rust/html/book/lifetimes.html
not an ELF executable
/nix/store/ns8vicm74rl50klsjjjy08mslwx2ffzs-rustc-1.0.0-beta.2/share/doc/rust/html/book/if-let.html
not an ELF executable
/nix/store/ns8vicm74rl50klsjjjy08mslwx2ffzs-rustc-1.0.0-beta.2/share/doc/rust/html/book/ufcs.html
not an ELF executable
/nix/store/ns8vicm74rl50klsjjjy08mslwx2ffzs-rustc-1.0.0-beta.2/share/doc/rust/html/book/crates-and-modules.html
not an ELF executable
/nix/store/ns8vicm74rl50klsjjjy08mslwx2ffzs-rustc-1.0.0-beta.2/share/doc/rust/html/book/ffi.html
not an ELF executable
/nix/store/ns8vicm74rl50klsjjjy08mslwx2ffzs-rustc-1.0.0-beta.2/share/doc/rust/html/FiraSans-Medium.woff
not an ELF executable
```

Can somebody who knows more about building code look into perhaps making this not happen? If I need to, I can open a new issue for it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7511
base-commit: f8d5b67c6192fb7791f10b621f43428503e56db2
