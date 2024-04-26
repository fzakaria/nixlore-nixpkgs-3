From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Fri, 26 Apr 2024 15:58:27 +0000
Message-ID: <8567.c2079668228@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-2079668228
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone tried doing a `git-fast-export` then `git-fast-import`? In theory, that should perfectly recreate the repository using only the necessary objects, but unlike `git repack`, it will be done by creating a new repository instead of mutating an existing one (which is what `make_deterministic_repo` does), which I think should be more deterministic.

I'm testing this:

```nix
{ pkgs
, lib
, stdenv
, git
, cacert
}:

stdenv.mkDerivation {
  name = "stable-git-test";
  dontUnpack = true;
  buildInputs = [
    git
    cacert
  ];
  buildPhase = ''
    git clone https://github.com/WxNzEMof/test.git stable-git-test-full
    git init stable-git-test
    git -C stable-git-test-full fast-export 837ef898e8213b9e0c86cb99581328b0d7541489 |
    git -C stable-git-test fast-import
    git -C stable-git-test update-ref HEAD 837ef898e8213b9e0c86cb99581328b0d7541489
    rm -rf stable-git-test/.git/hooks stable-git-test/.git/logs
  '';
  installPhase = ''
    mv stable-git-test $out
  '';
  outputHash = "sha256-zCuCvoC6u3u57br8nGPFNBaBakVqx9SHHIeRtN4YTEk=";
  outputHashMode = "recursive";
}
```

Seems deterministic so far, even with new commits, new branches...
