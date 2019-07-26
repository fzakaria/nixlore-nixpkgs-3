From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: fetchSubmodules is not recursive
Date: Fri, 26 Jul 2019 18:25:23 +0000
Message-ID: <61820.c515553846@nixpkgs.nixlore.dev>
In-Reply-To: <61820@nixpkgs.nixlore.dev>
References: <61820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61820#issuecomment-515553846
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~This is blocking #65041.~ I believe this issue can be closed.

As far as I can tell everything is working. Even [the logs referenced](https://gist.github.com/tbenst/fdf9426d7d6aadd7c1b59e010ebe423e#file-pytorch-fetchgit-L196) in this issue are checking out asmjit as expected. The problem @tbenst and I came across is that the third-party dependency of pytorch-1.1.0 didn't use submodules and relied on cmake to invoke git. This is corrected on May 14th, with pytorch-1.1.0 being released in April. Because of the change of behavior, it was pretty confusing to see what was happening.

- Update in pytorch: https://github.com/pytorch/pytorch/commit/ea13b53856c0ab41337183250c26f0432817eaa6#diff-15230e5dad94ffaefa7b526c0c1e89e5
- FBGEMM commit: https://github.com/pytorch/FBGEMM/commit/7de846addbddd66ee39892a18d0c32b33a3143f9

Below is an older comment with some (updated) testing methodology.

---

Here is a nix script which pulls down pytorch's submodule layout and gets the expected behavior.

My test was building with `nix-build -I nixpkgs=$(pwd) gitfetchtest.nix` with the following `gitfetchtest.nix`:

```
let
  pkgs = import ./. {};
in
with pkgs;

stdenv.mkDerivation {
  name = "x";
  src = fetchgit {
    url = https://github.com/pytorch/pytorch.git;
    sha256 = "1vp1dn0s32ds6f9f71drz2kqsv7zz0ain7d0wvifgjhm62xbdxw0";
    fetchSubmodules = true;
  };
  phases = [ "buildPhase" ];
  buildPhase = ''
    ls $src/third_party
    ls $src/third_party/fbgemm/
    ls $src/third_party/fbgemm/third_party
    echo "====================="
    ls $src/third_party/fbgemm/third_party/asmjit
    echo "====================="
    mkdir $out
    touch $out/foobar
  '';
}
```

The test is to see if `$src/third_party/fbgemm/third_party/asmjit` is non-empty. Use `rev = "v1.1.0"` to see an empty folder.
