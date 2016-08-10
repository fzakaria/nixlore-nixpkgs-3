From: "jezen" <jezen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package 'hoauth2-0.5.4.0' is broken
Date: Wed, 10 Aug 2016 21:53:46 +0000
Message-ID: <17652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17652
X-GitHub-Login: jezen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am unable to build my Haskell project because there is a problem with either 'hoauth2-0.5.4.0', or 'yesod-auth-oauth2-0.2.1', or both.

Part of the failed build output that I think may be relevant is here:
```
Configuring hoauth2-0.5.4.0...
Setup: At least the following dependencies are missing:
wai ==3.2.*, warp ==3.2.*
builder for ‘/nix/store/xdqszziy6ilb8rfqzy7a553yvmj62rc9-hoauth2-0.5.4.0.drv’ failed with exit code 1
building path(s) ‘/nix/store/y70n99fmgys9di3jid3z6rg9r612pa1q-mime-mail-ses-0.3.2.2’
cannot build derivation ‘/nix/store/krsl8c1y3cc1dilxnv6cqadihh6xxcyn-yesod-auth-oauth2-0.2.1.drv’: 1 dependencies couldn't be built
killing process 29320
```
The full failed build output is [here](http://sprunge.us/fQLc).

People who I think may be able to help include @peti, @LnL7, and @obadz.
### Steps to reproduce

This happens as a result of NixOps trying to build and deploy my Haskell project, as you can see in the full output linked to above.

_edit_: Actually, this issue can be reproduced with:
```
nix-build '<nixpkgs>' -A haskell.packages.ghc7103.hoauth2
```
## Technical details
- Compiling project with GHC 7.10.3
- System: Ubuntu 12.04 LTS
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre88190.a4161ac

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17652
