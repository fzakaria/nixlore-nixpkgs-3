From: "vanzef" <vanzef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackagesNg.racer-mode: fix default value for RUST_SRC_PATH
Date: Sun, 27 Jan 2019 06:56:56 +0000
Message-ID: <54194.c457893883@nixpkgs.nixlore.dev>
In-Reply-To: <54194@nixpkgs.nixlore.dev>
References: <54194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54194#issuecomment-457893883
X-GitHub-Login: vanzef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  lots of people probably aren't using nixpkgs' rust anyways, so the source won't be accurate.

I don't think this would be a problem -- `/usr/local/src/rust/src` is a fallback path and normally the proper path would be obtained with `rustc --print sysroot` which, I guess, works perfectly fine for those who installed `rustc` via `rustup` despite the hardcoded path in `racer-mode`

```
(defcustom racer-rust-src-path
  (or
   (getenv "RUST_SRC_PATH")
   (when (executable-find "rustc")
     (let* ((sysroot (s-trim-right
                      (shell-command-to-string
                       (format "%s --print sysroot" (executable-find "rustc")))))
            (src-path (f-join sysroot "lib/rustlib/src/rust/src")))
       (when (file-exists-p src-path)
         src-path)
       src-path))
   "/usr/local/src/rust/src")
```

> Can you do a closure size measurement?
```
/nix/store/4fqbdg0d5jagndzkjhns6j6kppwzv08a-emacs-racer-20181023.1604     385828576
/nix/store/xqdaf1zm726h1031zb6zdv9sa9ns74q5-emacs-racer-20181023.1604     641303584
```
The former is the `nix path-info -S` for `./result` without the patch and the latter -- with one.
