From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use buildGoPackage for all go packages.
Date: Tue, 18 Dec 2018 10:35:48 +0000
Message-ID: <52469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52469
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should always use `buildGoPackage` for programs build with go for the following reason:

- we set GOOS and GOARCH, which is necessary for cross-compilation
- we remove references to the go compiler automatically
- it sets the GOPATH to a sane value, which avoids some manual boiler-code
- sets GOCACHE
- other fixes we might apply in future

There are still a some packages left that have `go` in its buildInputs and uses `stdenv.mkDerivation` (found by using `ag 'buildInputs.*=.*\[.* go .*\]'`)

- [x] openshift
- [x] cni
- [ ] dcrd
- [ ] dcrdwallet
- [ ] gitlab-shell
- [x] gitlab-workhorse
- [ ] docker
- [x] containerd
- [x] runc
- [ ] boringssl
- [x] localtime
- [ ] tmsu

Here some tips for migration. Many of these packages are using make for building.
It can be still used by overriding `buildPhase` like this:
```
goPackagePath = "github.com/<owner>/<project>";
buildPhase = ''
  cd "go/src/$goPackagePath"
  make
'';
installPhase = ''
  # copy the compiled binary here
'';
```
In future we should also support `make` out of the box in `buildGoPackage` to avoid the boiler-code mentioned here.
cc @vdemeester

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52469
