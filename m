From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: fix dep on libiconv w/musl
Date: Sat, 24 Mar 2018 00:25:43 +0000
Message-ID: <37718.c375831292@nixpkgs.nixlore.dev>
In-Reply-To: <37718@nixpkgs.nixlore.dev>
References: <37718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37718#issuecomment-375831292
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37718&attempt_id=4bfd30c9-de6c-45d8-bb3d-ba4cbcaf9c61)

Attempted: gettext

Partial log (click to expand)
```
chmod -R u+w /nix/store/6chhwxykx2ra3kjqc9bfn3sy4knli2yv-CF-osx-10.10.5/System/Library/Frameworks
install_name_tool -id @rpath/CoreFoundation.framework/Versions/A/CoreFoundation /nix/store/6chhwxykx2ra3kjqc9bfn3sy4knli2yv-CF-osx-10.10.5/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
Installing done.  The framework is in /nix/store/6chhwxykx2ra3kjqc9bfn3sy4knli2yv-CF-osx-10.10.5/System/Library/Frameworks
post-installation fixup
strip is /nix/store/4q1c84f1ynfvsd85a932375sg0jc89v8-bootstrap-tools/bin/strip
patching script interpreter paths in /nix/store/6chhwxykx2ra3kjqc9bfn3sy4knli2yv-CF-osx-10.10.5
cannot build derivation '/nix/store/8531jnav21xjamn3rd6210k6sr4fyn1f-stdenv-darwin.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/h7inv3dv6hjfpx3d09kgfzv0djzjn272-libiconv-osx-10.11.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/agw215vaqbqd9zkvadrf0zzsm53r1598-gettext-0.19.8.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/agw215vaqbqd9zkvadrf0zzsm53r1598-gettext-0.19.8.drv' failed
```
