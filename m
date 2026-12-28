From: "jodizzle" <jodizzle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cxxbridge` related build failure: `taskwarrior3` & `katvan`
Date: Mon, 28 Dec 2026 01:28:02 +0000
Message-ID: <608140.c8135535745@nixpkgs.nixlore.dev>
In-Reply-To: <608140@nixpkgs.nixlore.dev>
References: <608140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608140#issuecomment-8135535745
X-GitHub-Login: jodizzle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228012802.HG7LdzHCjTNkcJj0nIXc3ISGcqNoApHR5wv92_qZLi8@z>

For what it's worth, I also ran into this issue and looked into it a bit.  After turning to Claude Opus 5.6, it identified this as a fix:
```diff
diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
index 8b517f55d71e..d8ef94a42767 100644
--- a/pkgs/by-name/ta/taskwarrior3/package.nix
+++ b/pkgs/by-name/ta/taskwarrior3/package.nix
@@ -114,6 +114,14 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/share/vim-plugins/task $out/share/nvim/site
   '';

+  # Since Cargo 1.100, `cargo install` uses the Cargo.lock shipped inside the
+  # crate. The one in cxxbridge-cmd pins newer dependencies than taskwarrior's
+  # own Cargo.lock, and those aren't vendored. Remove it, so that cargo resolves
+  # against the crates we do have.
+  postPatch = ''
+    rm "$cargoDepsCopy"/source-registry-0/cxxbridge-cmd-*/Cargo.lock
+  '';
+
   passthru.tests.nixos = nixosTests.taskchampion-sync-server;

   meta = {
```
I've tested this and it builds, but I wasn't sure I understood enough to PR anything.  Moreover, the issue allegedly has to do with Corrosion and updates to Cargo more than taskwarrior3 per se.

The following is verbatim output from Opus 5.6, if it's useful:

> This is a nixpkgs packaging bug, triggered by a behaviour change in Cargo 1.100. It isn’t your setup or a stale vendor hash. I reproduced your exact error with cargo 1.100.1, and a one-line change fixes it.
> #### What’s going wrong
>    1. Taskwarrior’s CMake build uses Corrosion, which runs cargo install cxxbridge-cmd --version 1.0.205 partway through the build. In the sandbox, that can only use the crates vendored from taskwarrior’s own Cargo.lock.
>    2. That lockfile has clap 4.6.6. The cxxbridge-cmd crate ships its own Cargo.lock, which pins clap 4.6.7.
>    3. Older Cargo ignored the bundled lockfile unless you passed --locked. Since 1.100, the lockfile packed in a .crate is honoured without any flag, and --locked does nothing. Your log shows rustc 1.100.1.
>
> Cargo therefore insists on 4.6.7, which was never vendored. nixpkgs already patches Corrosion to drop --locked for this reason, but that patch no longer has any effect. The “forgotten to be re-vendored” hint is misleading, and updating cargoDeps.hash won’t help.

It additionally links to https://doc.rust-lang.org/beta/cargo/CHANGELOG.html, which describes the changes to `--locked`.
