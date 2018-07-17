From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unable to install haskellPackages.greenclip, compilation error.
Date: Tue, 17 Jul 2018 18:06:13 +0000
Message-ID: <43684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43684
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to install `haskellPackages.greenclip` from unstable, but it's failing to compile.

I don't know enough about Haskell to debug it myself.

### Steps to reproduce
```sh-session
$  nix-env -f '<nixpkgs>' -iA haskellPackages.greenclip 
[...]
Preprocessing executable 'greenclip' for greenclip-2.0.1..
Building executable 'greenclip' for greenclip-2.0.1..
[1 of 2] Compiling Clipboard        ( src/Clipboard.hs, dist/build/greenclip/greenclip-tmp/Clipboard.o )

src/Clipboard.hs:51:3: warning: [-Wname-shadowing]
    This binding for ‘waitForEvent’ shadows the existing binding
      imported from ‘Graphics.X11.Xlib’ at src/Clipboard.hs:9:1-24
      (and originally defined in ‘Graphics.X11.Xlib.Event’)
   |  
51 |   waitForEvent display = do
   |   ^^^^^^^^^^^^ 
[2 of 2] Compiling Main             ( src/Main.hs, dist/build/greenclip/greenclip-tmp/Main.o )

src/Main.hs:74:48: error:
    Not in scope: type constructor or class ‘MonadCatch’
   |
74 | runDaemon :: (MonadIO m, MonadReader Config m, MonadCatch m) => m ()
   |                                                ^^^^^^^^^^
   
src/Main.hs:100:27: error:
    Ambiguous occurrence ‘timeout’
    It could refer to either ‘CP.timeout’,
                             imported from ‘ClassyPrelude’ at src/Main.hs:11:1-59
                             (and originally defined in ‘unliftio-0.2.7.0:UnliftIO.Timeout’)
                          or ‘System.Timeout.timeout’,
                             imported from ‘System.Timeout’ at src/Main.hs:21:38-44
    |                        
100 |     getSelectionFrom fn = timeout 1000000 fn <&> T.pack . fromMaybe mempty . join
    |                           ^^^^^^^ 
builder for '/nix/store/z5api0xikckxyknm9p2530rv9h2snmfd-greenclip-2.0.1.drv' failed with exit code 1
error: build of '/nix/store/z5api0xikckxyknm9p2530rv9h2snmfd-greenclip-2.0.1.drv' failed
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.5, NixOS, 18.09pre145679.dae9cf6106d (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos"`
 - channels(kalbasit): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43684
