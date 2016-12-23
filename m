From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?ghcjs_haddock_doesn=E2=80=99t_build_linked_source?=
Date: Fri, 23 Dec 2016 15:50:18 +0000
Message-ID: <21376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21376
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For ghcjs packages haddocks the modules are built just fine, but the sources are not linked (`html/src` folder is missing).

```
> nix-shell -E 'haskell.packages.ghcjsHEAD.ghcWithPackages (h: [h.ghcjs-base])'
$ chromium $nativeBuildInputs
``` 

For reference, here is the build log of that command:
[log.txt](https://github.com/NixOS/nixpkgs/files/671054/log.txt)

cc @cstrahan @peti @ryantrinkle @TravisWhitaker

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21376
