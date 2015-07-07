From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc can fail to find header files (and libraries?) when building packages
Date: Tue, 07 Jul 2015 02:09:05 +0000
Message-ID: <8676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8676
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following bash scripts have a function called `badPath`:

```
nixpkgs/pkgs/build-support/cc-wrapper/utils.sh
nixpkgs/pkgs/build-support/gcc-cross-wrapper/utils.sh
nixpkgs/pkgs/build-support/gcc-wrapper-old/utils.sh
```

This function is called from the `gcc` wrapper script, for example, when building a package (but only when `NIX_ENFORCE_PURITY` is `1`). It is used to filter out include paths and library paths passed to gcc, so that only paths in the nix store, in `/tmp` or in `$NIX_BUILD_TOP` are accepted (the remaining are filtered out).

However, if a command such as `gcc -I//tmp//...` is used during compilation, then the provided include path is filtered out even though it shouldn't, because `//tmp//` is equivalent to `/tmp/`, but the function is doing a comparison to see if the path literally starts with `/tmp`. I assume the same happens to the other paths (`$NIX_BUILD_TOP`, `$NIX_STORE` and `/dev/null`).

The approached used in that function is quite brittle, because (for example) a path such as `/tmp/../dev/sda` would be accepted even though it should be filtered out (I know this shouldn't be a security issue, but still... the function is not really doing what it's supposed to do).

I believe this function should either be removed (it's redundant when using chroot builds, I think), or there should be some kind of normalization done before doing the path comparison. For example, `realpath(1)` or `readlink(1)` could be used, although I don't know whether it would have other implications (e.g. should symlinks be followed? Would that cause other breakage?).

(BTW, as an aside, I'm not sure why there are various practically identical copies of this function in nixpkgs...)

Note that this bug actually caused me to waste a significant amount of time debugging an (apparently quite perplexing) build failure when updating a package...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8676
