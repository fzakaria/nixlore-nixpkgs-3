From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.GLUT missing freeglut binding
Date: Fri, 05 Aug 2016 19:57:37 +0000
Message-ID: <17547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17547
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` haskell
import Graphics.UI.GLUT

main :: IO ()
main = do
  (_progName, _args) <- getArgsAndInitialize
  _window <- createWindow "Hello World"
  displayCallback $= display
  mainLoop

display :: DisplayCallback
display = do
  clear [ ColorBuffer ]
  flush
```
```
> ghc test.hs
> ./test
test: user error (unknown GLUT entry glutInit)
```
I tried
```
  GLUT = overrideCabal super.GLUT (drv: { librarySystemDepends = [ pkgs.freeglut ]; });
```
in `configuration-common`, but to no avail.

cc @bennofs @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17547
