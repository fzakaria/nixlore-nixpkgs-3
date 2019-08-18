From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Sun, 18 Aug 2019 22:37:08 +0000
Message-ID: <66762.c522362845@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-522362845
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Actually, I went ahead and rebuilt it using `musl`, and it builds well:
```
du -scbh $(nix-store -qR result/)
3.7M    /nix/store/x79gpgq6n92salzdnvay4hn3015qq2f8-musl-1.1.22
152K    /nix/store/5ra7bfg9v4p8d2wwv7amlcxzfjgw4smd-zlib-1.2.11
1.3M    /nix/store/b26c3f1py2wy0qbfinfidivdd8kzzqkv-bash-4.4-p23
3.6M    /nix/store/bakcmwwia178r95h5wanz9ri3icjwkqs-openssl-1.0.2s
273K    /nix/store/cg7j2g06jfg1r7c5gvjgqbwjvrmzwx0v-expat-2.2.7
61K     /nix/store/hd8iw5kij9a4w6r84d7g8szfamf5210r-libffi-3.2.1
179K    /nix/store/l4p2hq7ny2qlxxypalxaqlkq6hyngm5v-xz-5.2.4
82K     /nix/store/pbfiliv1yb2gl1kaclva04ylwwrhmw64-bzip2-1.0.6.0.1
2.8M    /nix/store/sdscb1h5fz4kvvgrqrxvmkw082phxh9x-gcc-7.4.0-lib
27M     /nix/store/jh9km68sg37ghylhcmsk2nyl58ivgycf-python3-3.7.4
39M     total
```
Here's the script:
```
with import <nixpkgs> {
  overlays = [
   (self: super: {
     python3Slim =
       let smallPackage = self.pkgsMusl.python3.override {
             self = self.python3Slim;
             readline = null;
             ncurses = null;
             gdbm = null;
             sqlite = null;
           };
       in smallPackage.overrideAttrs (old: {
         postFixup = ''
           find $out -type d | grep -e 'test' -e 'tkinter' -e 'idle' | xargs rm -rf
           find $out -type d -iname '__pycache__' | xargs rm -rf
         '';
       });
   })
  ];
};
python3Slim
```
Time to play on Alpine field!
