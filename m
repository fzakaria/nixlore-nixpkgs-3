From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt libraries shouldn't end up in system-path
Date: Sat, 09 Jul 2016 15:06:57 +0000
Message-ID: <15498.c231538854@nixpkgs.nixlore.dev>
In-Reply-To: <15498@nixpkgs.nixlore.dev>
References: <15498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15498#issuecomment-231538854
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came up with this derivation to help track down system packages with Qt dependencies:
```
let
  nixos = import <nixpkgs/nixos> {};
  pkgs = import <nixpkgs> {};
  inherit (pkgs) lib;
in pkgs.runCommand "test" {} ''
  touch $out
  ${lib.concatMapStringsSep "\n" (pkg:
    let bpkg = lib.getBin pkg;
    in ''
      qtver="$(sed -n 's,.*qtbase-\([^/]*\).*,\1,p' ${bpkg}/nix-support/propagated-user-env-packages 2>/dev/null || true)"
      if [ -n "$qtver" ]; then
        echo "${bpkg}: $qtver" >> $out
      fi
    ''
    ) nixos.config.environment.systemPackages}
''
```
Paste it to a file and `nix-build` it. Look into `result`. It may be inaccurate w.r.t. multiple outputs but should do a good job in most cases.

cc @womfoo
