From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] freeorion: 0.4.5 -> 0.4.6
Date: Wed, 28 Dec 2016 23:21:51 +0000
Message-ID: <21483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21483
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The patch was presumably included in this release, so I removed it. However the game doesn't work because rpath from all 3 binaries is missing "/nix/store/*-freeorion-0.4.6/lib/freeorion/" that was present in 0.4.5. I believe it may have something to do with the  log:

```

-- Installing: /nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/lib/freeorion/libGiGi.so
-- Set runtime path of "/nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/lib/freeorion/libGiGi.so" to "/nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6//nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/lib/freeorion"
-- Installing: /nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/lib/freeorion/libGiGiSDL.so
-- Set runtime path of "/nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/lib/freeorion/libGiGiSDL.so" to "/nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6//nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/lib/freeorion"
-- Installing: /nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/lib/freeorion/libfreeorionparse.so
-- Set runtime path of "/nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/lib/freeorion/libfreeorionparse.so" to "/nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6//nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/lib/freeorion"
-- Installing: /nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/bin/freeoriond
-- Set runtime path of "/nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/bin/freeoriond" to "/nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6//nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/lib/freeorion"
-- Installing: /nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/bin/freeorionca
-- Set runtime path of "/nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/bin/freeorionca" to "/nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6//nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/lib/freeorion"
-- Installing: /nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/bin/freeorion
-- Set runtime path of "/nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/bin/freeorion" to "/nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6//nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/lib/freeorion"


[q[ppost-installation fixup
[pshrinking RPATHs of ELF executables and libraries in /nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6
shrinking /nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/lib/freeorion/libfreeorioncommon.so
shrinking /nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/lib/freeorion/libGiGi.so
shrinking /nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/lib/freeorion/libGiGiSDL.so
shrinking /nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/lib/freeorion/libfreeorionparse.so
shrinking /nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/bin/freeoriond
shrinking /nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/bin/freeorionca
shrinking /nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/bin/.freeorion-wrapped
[q[pstripping (with flags -S) in /nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/lib  /nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/bin 
strip:/nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/bin/freeorion: File format not recognized
[q[ppatching script interpreter paths in /nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6
/nix/store/jbly65km73962kmv8mqk0kq4zyzfsvpw-freeorion-0.4.6/fixpaths/fix-paths: interpreter directive changed from "/bin/sh" to "/nix/store/3wyrnmp1bjfqg7njx6kzj6fnzyampbf5-bash-4.3-p46/bin/sh"
[q[q
```


Looks like the path is showing doubled? Is that part of the application build or nixpkgs's binary patching?

edit: does it have something to do with this: https://github.com/freeorion/freeorion/commit/6875fd238a375618d6f32d63b6501ef8500a641a ?

edit2: think I found the problem: https://github.com/freeorion/freeorion/commit/d87fd278225fb35836471eb0425b6675530d22d9#diff-af3b638bc2a3e6c650974192a53c7291L36

edit3: fixed.


###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21483
base-commit: 3fcdbedbef35e0d01e09af832c5636382dfd2450
