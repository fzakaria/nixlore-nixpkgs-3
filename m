From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.networkmanager_strongswan does not work with NetworkManager
Date: Tue, 03 Oct 2017 09:22:20 +0000
Message-ID: <29873.c333787325@nixpkgs.nixlore.dev>
In-Reply-To: <29873@nixpkgs.nixlore.dev>
References: <29873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29873#issuecomment-333787325
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it is, because it replaces `pkgs.networkmanager_strongswan` with `pkgs.pkgs.networkmanager_strongswan` again and again. You know, like if a cheese cake is made up from 50 % cheese cake and 50% cheese, then its made up from 100% cheese cake if your recursion depth is big enough...

Back to the topic: That configuration does work in terms of being able to build the system, but not in terms of being able to connect to the VPN. The `charon-nm` is build, which is very good. However, I still get the error that `charon-nm` is not found, because `networkmanager_strongswan` is still looking inside its own store for it, despite `charon-nm` being build inside `strongswan`s store. So, something inside 
```
(pkgs.networkmanager_strongswan.overrideAttrs (attrs: {
         configureFlags = [ "--with-charon=${strongswan}/libexec/ipsec/charon-nm" ];
       }))
```
is still not doing what it should.
