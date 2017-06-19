From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-mac causes `nix-store --optimise` to fail
Date: Mon, 19 Jun 2017 06:37:57 +0000
Message-ID: <25819.c309351473@nixpkgs.nixlore.dev>
In-Reply-To: <25819@nixpkgs.nixlore.dev>
References: <25819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25819#issuecomment-309351473
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No flags anywhere, still fails:

```
$ /bin/ls -lOd /nix/store/diw4mj51kw8njrv36ah7b3bjmkmvamph-pinentry-mac-0.9.4{,/Applications{,/pinentry-mac.app{,/Contents{,/PkgInfo}}}}
dr-xr-xr-x  3 root  nixbld  - 102 Jan  1  1970 /nix/store/diw4mj51kw8njrv36ah7b3bjmkmvamph-pinentry-mac-0.9.4
dr-xr-xr-x  3 root  nixbld  - 102 Jan  1  1970 /nix/store/diw4mj51kw8njrv36ah7b3bjmkmvamph-pinentry-mac-0.9.4/Applications
dr-xr-xr-x  3 root  nixbld  - 102 Jan  1  1970 /nix/store/diw4mj51kw8njrv36ah7b3bjmkmvamph-pinentry-mac-0.9.4/Applications/pinentry-mac.app
dr-xr-xr-x  6 root  nixbld  - 204 Jan  1  1970 /nix/store/diw4mj51kw8njrv36ah7b3bjmkmvamph-pinentry-mac-0.9.4/Applications/pinentry-mac.app/Contents
-r--r--r--  1 root  nixbld  -   8 Jan  1  1970 /nix/store/diw4mj51kw8njrv36ah7b3bjmkmvamph-pinentry-mac-0.9.4/Applications/pinentry-mac.app/Contents/PkgInfo
```

(the `-` after `nixbld` is `uchg` if I set that flag, `schg,uchg` if I set both of those, etc)
