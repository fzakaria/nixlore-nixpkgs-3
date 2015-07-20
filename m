From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document the fact that ~/.ghc contents may interfere with GHC as installled by Nix
Date: Mon, 20 Jul 2015 12:10:22 +0000
Message-ID: <8888.c122865114@nixpkgs.nixlore.dev>
In-Reply-To: <8888@nixpkgs.nixlore.dev>
References: <8888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8888#issuecomment-122865114
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured it out! I had previously done some cabal install or something that populated stuff in ~/.ghc/x86_64-linux-7.10.1/package.conf.d/:

```
$ ls ~/.ghc/x86_64-linux-7.10.1/package.conf.d/
aeson-0.9.0.1-aec0259332a50714c7eb29e5d09c0f02.conf             js-jquery-1.11.3-71d9f69a9487800341c2b1a9ea2903f2.conf       shake-0.15.4-81a20397489f2b1aea9cca1f00c24a08.conf
appar-0.1.4-4bc5b0597a63038176cc0329e74ad375.conf               lifted-base-0.2.3.6-0816298bf4a80e3928ab5d5c02dd3823.conf    simple-sendfile-0.2.21-c0ccfb085a4ebfa91f8566f5a7304318.conf
attoparsec-0.13.0.1-320991fb573b51aa07d37e52c2b02288.conf       mmorph-1.0.4-4f294927e8a27bdab893f885d71eac65.conf           stm-2.4.4-1ae235706b0ce6e6ef8d19cd83227592.conf
auto-update-0.1.2.2-911de7ca12c6b21b9fc101236242cccb.conf       monad-control-1.0.0.4-e5c47ade6db4e1bf3268dc1cdc5fdb1e.conf  syb-0.5.1-9c22b124c53290dc8251e48995b9698d.conf
blaze-builder-0.4.0.1-bab26a30fba957c623746d00f18aec3a.conf     mtl-2.2.1-9986828fc95bc8459870303efaabd81e.conf              tagsoup-0.13.3-09577b2a425d9d2170ceab228ab69199.conf
byteorder-1.0.4-34904fc7a33a54eaddd22171b75ba4e7.conf           mwc-random-0.13.3.2-ebf32fe8cd71a8e2febe9197eb40bd0a.conf    text-1.2.1.1-e2477224a964de7f076f81877e94e68f.conf
case-insensitive-1.2.0.4-cc72d0c8dbe680cb1e3f8c723bfda680.conf  network-2.6.2.1-d8eece37fed05c5fe286461dc0f78883.conf        tf-random-0.5-b7c4400691a8ee4d685ae4c8af88785b.conf
...
```

(I see mtl and network in there, two libraries I had issues with.)

After moving that directory out of the way, my haskell env is working:

```
$ mv ~/.ghc/x86_64-linux-7.10.1/ ~/.ghc/x86_64-linux-7.10.1.renamed
$ nix-shell
[nix-shell:~/haskell-stuff]$ ghci
GHCi, version 7.10.1: http://www.haskell.org/ghc/  :? for help
Prelude> :m +Text.Regex.Posix Network
Prelude Text.Regex.Posix Network>  "my left foot" =~ "foo" :: Bool
True
```
