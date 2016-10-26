From: "sid-kap" <sid-kap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should xorg.libXrender depend on xorg.renderproto?
Date: Wed, 26 Oct 2016 23:17:38 +0000
Message-ID: <19909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19909
X-GitHub-Login: sid-kap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I was building the X11-xft haskell packages, which depends on xorg.libXrender. When I was building it, I got the following error: 

```
   Configuring X11-xft-0.3.1...
    Building X11-xft-0.3.1...
    Preprocessing library X11-xft-0.3.1...
    In file included from /nix/store/c2agadvhwg3cz3qbzsy5fbmcgjkbsn78-libXft-2.3.2-dev/include/X11/Xft/Xft.h:42:0,
                     from Xft.hsc:62:
    /nix/store/s8lm5v6aafjahj186y9dfmj7i83686sr-libXrender-0.9.9-dev/include/X11/extensions/Xrender.h:33:35: fatal error: X11/extensions/render.h: No such file or directory
    compilation terminated.
```

This suggests that libXrender depends on `X11/extensions/render.h`, which is contained in `xorg.renderproto`. Should we add this to the `buildInputs` for libXrender?
## Technical details
- System: 17.03pre93673.09e4b78 (Gorilla)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: 17.03pre93673.09e4b78

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19909
