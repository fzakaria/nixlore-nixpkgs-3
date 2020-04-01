From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current ghc-8.8.3 has been corrupted in Hydra cache
Date: Wed, 01 Apr 2020 13:45:29 +0000
Message-ID: <83971.c607258795@nixpkgs.nixlore.dev>
In-Reply-To: <83971@nixpkgs.nixlore.dev>
References: <83971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83971#issuecomment-607258795
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fetch it okay:

```
[grahamc@Petunia:~]$ nix-store -r /nix/store/dhnspmn5hc312lm46a98w4n1bz27bp40-ghc-8.8.3
these paths will be fetched (134.19 MiB download, 1863.96 MiB unpacked):
  /nix/store/dhnspmn5hc312lm46a98w4n1bz27bp40-ghc-8.8.3
  /nix/store/jvkljrfxk8svpak297a0raqyrm10xq3h-ghc-8.8.3-doc
copying path '/nix/store/jvkljrfxk8svpak297a0raqyrm10xq3h-ghc-8.8.3-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/dhnspmn5hc312lm46a98w4n1bz27bp40-ghc-8.8.3' from 'https://cache.nixos.org'...
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/dhnspmn5hc312lm46a98w4n1bz27bp40-ghc-8.8.3
```


but the two arguments you provide don't seem to work for me?

```
[grahamc@Petunia:~]$ nix-store --verify-path --repair /nix/store/dhnspmn5hc312lm46a98w4n1bz27bp40-ghc-8.8.3
error: no flags expected
Try 'nix-store --help' for more information.
```

when I verify-path on its own, it seems okay:

```
[grahamc@Petunia:~]$ nix-store --verify-path  /nix/store/dhnspmn5hc312lm46a98w4n1bz27bp40-ghc-8.8.3  ; echo $?
0
```

Can you post the hash you get with:

```
[grahamc@Petunia:~]$ nix hash-path /nix/store/dhnspmn5hc312lm46a98w4n1bz27bp40-ghc-8.8.3
sha256-X1cmrtxXmar4P1L+Om7edBeo3I8lEx9dyX2Ti4Z6LQY=
```
