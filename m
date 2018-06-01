From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail to build scikit-learn. tests fail.
Date: Fri, 01 Jun 2018 01:34:11 +0000
Message-ID: <35436.c393732237@nixpkgs.nixlore.dev>
In-Reply-To: <35436@nixpkgs.nixlore.dev>
References: <35436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35436#issuecomment-393732237
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't yet change my commit hash, is there a way to do this https://github.com/NixOS/nixpkgs/issues/35436#issuecomment-368266848 but with a package that depends on `scikitlearn`? That is, I'm using `imbalanced-learn` which relies on `scikitlearn` and this error prevents `imbalanced-learn` from building. What is the way to override the `checkPhase` in this situation?

---

```nix
let
  scikitlearn = python35.pkgs.scikitlearn.overridePythonAttrs (oldAttrs: {
    checkPhase = ''
      HOME=$TMPDIR OMP_NUM_THREADS=1 nosetests --doctest-options=+SKIP $out/${python35.sitePackages}/sklearn/
    '';
  });
in
  (imbalanced-learn.override { scikitlearn = scikitlearn; })
```

I tried the above, but it didn't work.
