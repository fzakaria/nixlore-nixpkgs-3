From: "ProducerMatt" <ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hoogle itself cannot be built using `ghcWithHoogle`
Date: Wed, 21 Aug 2024 02:13:47 +0000
Message-ID: <41279.c2300229779@nixpkgs.nixlore.dev>
In-Reply-To: <41279@nixpkgs.nixlore.dev>
References: <41279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41279#issuecomment-2300229779
X-GitHub-Login: ProducerMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still causes a fail. Perhaps `withHoogle` could throw an error if the requested package list includes Hoogle itself? That would immediately indicate the needed solution.

```shell
$ nix log /nix/store/dah3c3pcshkpvr79ywrmrl7s45csgf0g-hoogle-with-packages.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/dah3c3pcshkpvr79ywrmrl7s45csgf0g-hoogle-with-packages.drv^*'
importing builtin packages
importing other packages
building hoogle database
Starting generate
[21/180] base... 0.54s
[79/180] foundation... 0.08s
[83/180] ghc... 1.94s
[106/180] hoogle... hoogle: hseToItem failed, Add mode = embed support
CallStack (from HasCallStack):
  error, called at src/Input/Haddock.hs:90:47 in hoogle-5.0.18.4-DpPEbFz8gAr5yF6LitRXbE:Input.Haddock
```
