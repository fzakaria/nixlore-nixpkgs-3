From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stack repl can't input chinese in nixos system without --no-nix-pure
Date: Mon, 10 Dec 2018 08:30:41 +0000
Message-ID: <51818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51818
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stack repl can't input chinese in nixos system without --no-nix-pure!

```
[larluo@nixos-larluo:~/my-work/haskell-example/hweixin]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 19.03pre155751.45a419ab5a2 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre155751.45a419ab5a2, nixpkgs-19.03pre155767.8070a6333f3"`
 - channels(larluo): `"nixos-unstable-19.03pre161883.e85c1f58680, nixpkgs-unstable-19.03pre160749.3a393eecafb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

[larluo@nixos-larluo:~/my-work/haskell-example/hweixin]$ stack --version
1.9.3 x86_64 hpack-0.31.1

```

/etc/nixos/configuration
```
  i18n = {
    consoleKeyMap = "us";
    defaultLocale = "en_US.UTF-8";
    supportedLocales = [ "en_US.UTF-8/UTF-8"
                         "zh_CN.UTF-8/UTF-8"
                         "zh_CN/GB2312"
                         "zh_CN.GBK/GBK"
                         "zh_CN.GB18030/GB18030"
                         "zh_TW.UTF-8/UTF-8"
                         "zh_TW/BIG5" ];
  };
  i18n.inputMethod = {
    enabled = "fcitx" ;
    fcitx.engines = with pkgs.fcitx-engines; [ rime ] ;
  };
```
```
[larluo@nixos-larluo:~/my-work/haskell-example/hweixin]$ stack --no-nix-pure repl
Using main module: 1. Package `hweixin' component exe:hweixin-exe with main-is file: /home/larluo/my-work/haskell-example/hweixin/app/Main.hs
hweixin-0.1.0.0: initial-build-steps (lib + exe)
The following GHC options are incompatible with GHCi and have not been passed to it: -threaded
Configuring GHCi with the following packages: hweixin
GHCi, version 8.4.4: http://www.haskell.org/ghc/  :? for help
[1 of 3] Compiling CQREncode        ( /home/larluo/my-work/haskell-example/hweixin/.stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1/build/CQREncode.hs, interpreted )
[2 of 3] Compiling Lib              ( /home/larluo/my-work/haskell-example/hweixin/src/Lib.hs, interpreted )
[3 of 3] Compiling Main             ( /home/larluo/my-work/haskell-example/hweixin/app/Main.hs, interpreted )
Ok, three modules loaded.
Loaded GHCi configuration from /run/user/1000/haskell-stack-ghci/61d9c0e6/ghci-script
*Main CQREncode Lib> putStrLn "我是中国人"
我是中国人
*Main CQREncode Lib> :quit
Leaving GHCi.

[larluo@nixos-larluo:~/my-work/haskell-example/hweixin]$ stack repl
Using main module: 1. Package `hweixin' component exe:hweixin-exe with main-is file: /home/larluo/my-work/haskell-example/hweixin/app/Main.hs
hweixin-0.1.0.0: initial-build-steps (lib + exe)
The following GHC options are incompatible with GHCi and have not been passed to it: -threaded
Configuring GHCi with the following packages: hweixin
GHCi, version 8.4.4: http://www.haskell.org/ghc/  :? for help
[1 of 3] Compiling CQREncode        ( /home/larluo/my-work/haskell-example/hweixin/.stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1/build/CQREncode.hs, interpreted )
[2 of 3] Compiling Lib              ( /home/larluo/my-work/haskell-example/hweixin/src/Lib.hs, interpreted )
[3 of 3] Compiling Main             ( /home/larluo/my-work/haskell-example/hweixin/app/Main.hs, interpreted )
Ok, three modules loaded.
Loaded GHCi configuration from /run/user/1000/haskell-stack-ghci/61d9c0e6/ghci-script
*Main CQREncode Lib> putStrLn "???????????????"
???????????????
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51818
