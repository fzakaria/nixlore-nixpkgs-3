From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio: 3.0.3 -> 3.1.1
Date: Wed, 25 Dec 2019 23:28:05 +0000
Message-ID: <76384.r336388908@nixpkgs.nixlore.dev>
In-Reply-To: <76384@nixpkgs.nixlore.dev>
References: <76384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76384#pullrequestreview-336388908
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
nix-review pr 76384
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/76384/head:refs/nix-review/1
remote: Enumerating objects: 288, done.
remote: Counting objects: 100% (288/288), done.
remote: Compressing objects: 100% (8/8), done.
remote: Total 415 (delta 280), reused 280 (delta 280), pack-reused 127
Receiving objects: 100% (415/415), 109.15 KiB | 614.00 KiB/s, done.
Resolving deltas: 100% (306/306), completed with 151 local objects.
From https://github.com/NixOS/nixpkgs
   dcd5be4af6a..5dc7050bd66  master               -> refs/nix-review/0
 + 6bff3d8be59...89e4412e9bb refs/pull/76384/head -> refs/nix-review/1  (forced update)
$ git worktree add /home/palo/.cache/nix-review/pr-76384/nixpkgs 5dc7050bd6626bbedc3716e3912c0eeedb7149a5
Preparing worktree (detached HEAD 5dc7050bd66)
Updating files: 100% (20550/20550), done.
HEAD is now at 5dc7050bd66 Merge pull request #75400 from nand0p/ethminer-v18
$ git merge --no-commit 89e4412e9bba0c6533c458dbcc58f10709bb50ff
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/palo/.cache/nix-review/pr-76384/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
warning: unable to download 'https://cache.nixos.org/nar/06lwzzaqaw5pyi9c9hwinciq0z7m9h26fyjcg2jxhrw8zn0r3ypi.nar.xz': HTTP error 200 (curl error: Timeout was reached); retrying from offset 22084587 in 312 ms
builder for '/nix/store/pxha5ssg471f9sp7ksyyfqqhk7dgj62k-bitwig-studio-1.3.16.drv' failed with exit code 1; last 10 log lines:
    libjvm.so -> found: /nix/store/70424c51b4nc4aj8yz9fwx96qk2nil9c-bitwig-studio-1.3.16/libexec/lib/jre/lib/amd64/server/libjvm.so
  setting RPATH to: /nix/store/70424c51b4nc4aj8yz9fwx96qk2nil9c-bitwig-studio-1.3.16/libexec/lib/jre/lib/amd64:/nix/store/70424c51b4nc4aj8yz9fwx96qk2nil9c-bitwig-studio-1.3.16/libexec/lib/jre/lib/amd64/server
  searching for dependencies of /nix/store/70424c51b4nc4aj8yz9fwx96qk2nil9c-bitwig-studio-1.3.16/libexec/lib/jre/lib/amd64/libjava_crw_demo.so
  searching for dependencies of /nix/store/70424c51b4nc4aj8yz9fwx96qk2nil9c-bitwig-studio-1.3.16/libexec/lib/jre/lib/amd64/libj2pkcs11.so
  searching for dependencies of /nix/store/70424c51b4nc4aj8yz9fwx96qk2nil9c-bitwig-studio-1.3.16/libexec/lib/jre/lib/amd64/libavplugin-54.so
    libgstreamer-lite.so -> found: /nix/store/70424c51b4nc4aj8yz9fwx96qk2nil9c-bitwig-studio-1.3.16/libexec/lib/jre/lib/amd64/libgstreamer-lite.so
    libgobject-2.0.so.0 -> found: /nix/store/p89djj12rg449dbmkfbcby5wilb9iyfy-glib-2.62.3/lib/libgobject-2.0.so.0
    libglib-2.0.so.0 -> found: /nix/store/p89djj12rg449dbmkfbcby5wilb9iyfy-glib-2.62.3/lib/libglib-2.0.so.0
    libavcodec.so.54 -> not found!
    libavformat.so.54 -> not found!
builder for '/nix/store/ib0va0kqjdknapjjpy7fcxnlfnnp13wv-bitwig-studio-2.5.drv' failed with exit code 1; last 10 log lines:
    libgstreamer-lite.so -> found: /nix/store/6acz7b5kp1vadd773xjgm7agx09hp410-bitwig-studio-2.5/libexec/lib/jre/lib/amd64/libgstreamer-lite.so
    libgobject-2.0.so.0 -> found: /nix/store/p89djj12rg449dbmkfbcby5wilb9iyfy-glib-2.62.3/lib/libgobject-2.0.so.0
    libglib-2.0.so.0 -> found: /nix/store/p89djj12rg449dbmkfbcby5wilb9iyfy-glib-2.62.3/lib/libglib-2.0.so.0
  setting RPATH to: /nix/store/6acz7b5kp1vadd773xjgm7agx09hp410-bitwig-studio-2.5/libexec/lib/jre/lib/amd64:/nix/store/p89djj12rg449dbmkfbcby5wilb9iyfy-glib-2.62.3/lib:/nix/store/p89djj12rg449dbmkfbcby5wilb9iyfy-glib-2.62.3/lib
  searching for dependencies of /nix/store/6acz7b5kp1vadd773xjgm7agx09hp410-bitwig-studio-2.5/libexec/lib/jre/lib/amd64/libavplugin-55.so
    libgstreamer-lite.so -> found: /nix/store/6acz7b5kp1vadd773xjgm7agx09hp410-bitwig-studio-2.5/libexec/lib/jre/lib/amd64/libgstreamer-lite.so
    libgobject-2.0.so.0 -> found: /nix/store/p89djj12rg449dbmkfbcby5wilb9iyfy-glib-2.62.3/lib/libgobject-2.0.so.0
    libglib-2.0.so.0 -> found: /nix/store/p89djj12rg449dbmkfbcby5wilb9iyfy-glib-2.62.3/lib/libglib-2.0.so.0
    libavcodec.so.55 -> not found!
    libavformat.so.55 -> not found!
cannot build derivation '/nix/store/aksqlhajl7kpk2f266527ljjj06pr6pw-env.drv': 2 dependencies couldn't be built
[4 built (2 failed), 68 copied (376.3 MiB), 97.0 MiB DL]
error: build of '/nix/store/aksqlhajl7kpk2f266527ljjj06pr6pw-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/76384
2 package failed to build:
bitwig-studio1 bitwig-studio2

1 package were build:
bitwig-studio

$ nix-shell /home/palo/.cache/nix-review/pr-76384/shell.nix
```

this pull request breaks `bitwig-studio1` and `bitwig-studio2`.
You have to overwrite or copy `bitwig-studio3.nix`
