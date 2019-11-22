From: "neongreen" <neongreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: closure size: protobuf depends on C++ compiler
Date: Fri, 22 Nov 2019 13:58:13 +0000
Message-ID: <73919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73919
X-GitHub-Login: neongreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Look at `nixpkgs.protobuf`:

```
$ nix-env -iA nixpkgs.protobuf
installing 'protobuf-3.7.1'
these paths will be fetched (2.14 MiB download, 17.78 MiB unpacked):
  /nix/store/mdybbfzbpdidmw95kj4r7z0cizrr3lfl-protobuf-3.7.1
```

How big is the closure? 700 MB

```
$ nix path-info -S /nix/store/mdybbfzbpdidmw95kj4r7z0cizrr3lfl-protobuf-3.7.1
/nix/store/mdybbfzbpdidmw95kj4r7z0cizrr3lfl-protobuf-3.7.1	  726819112
```

Why? Because it depends on clang (on macOS, at least)

```
$ nix why-depends /nix/store/mdybbfzbpdidmw95kj4r7z0cizrr3lfl-protobuf-3.7.1 /nix/store/h73a7xhf6l517dnk2sw0b4q64jbmaijn-clang-7.1.0

/nix/store/mdybbfzbpdidmw95kj4r7z0cizrr3lfl-protobuf-3.7.1
╚═══lib/libprotobuf.a: …:..................../nix/store/1vnw05l6bz30whmiang9i3156c064y7d
    => /nix/store/1vnw05l6bz30whmiang9i3156c064y7d-clang-wrapper-7.1.0
    ╚═══bin/clang: …k disable=SC2193.[[ "/nix/store/h73a7xhf6l517dnk2sw0b4q64jbmaijn-cla
        => /nix/store/h73a7xhf6l517dnk2sw0b4q64jbmaijn-clang-7.1.0
```

**Metadata**

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.2`
 - channels(yom): `"nixpkgs-20.03pre200237.561b40dacbf"`
 - nixpkgs: `/Users/yom/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73919
