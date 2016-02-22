From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitk broken on darwin (tcl/tk issue.)
Date: Mon, 22 Feb 2016 19:57:33 +0000
Message-ID: <13377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13377
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having installed the current `gitAndTools.gitFull` binaries on OS X, I get an error upon executing `gitk`.

```
knedlbook:~ sepp$ gitk
dyld: Library not loaded: /nix/store/a3b1fcm18hrgqr94rqdskl9q4gmlbqsp-tk-8.6.4/lib:/nix/store/5w3l3ibjd70r3lcwdyc4nphqf3bpck5h-tcl-8.6.4/lib/libtk8.6.dylib
  Referenced from: /nix/store/a3b1fcm18hrgqr94rqdskl9q4gmlbqsp-tk-8.6.4/bin/wish
  Reason: image not found
```

It seems that on installation of `tk-8.6.4`, the `wish` binary somehow incorrectly got linked using a colon separated list containing both `tk` and `tcl`:

```
/nix/store/a3b1fcm18hrgqr94rqdskl9q4gmlbqsp-tk-8.6.4/lib:/nix/store/5w3l3ibjd70r3lcwdyc4nphqf3bpck5h-tcl-8.6.4/lib/libtk8.6.dylib
```

 when it should actually be only the path to `libtk8.6.dylib`:

```
/nix/store/a3b1fcm18hrgqr94rqdskl9q4gmlbqsp-tk-8.6.4/lib/libtk8.6.dylib
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13377
