From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudatoolkit: Split output breaks inflexible build systems (TensorFlow)
Date: Tue, 19 Sep 2017 20:59:57 +0000
Message-ID: <29575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29575
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

bb1c9b027d343f2ce263496582d6b56af8af92e6 moved `libcudart.so` into a separate derivation output. This is troublesome for inflexible build systems that expect to find CUDA artifacts relative to a single path (typically the `nvcc` install path). Specifically, TensorFlow's rather arcane build system expects to be fed a single `CUDA_HOME` environment variable, and locates all CUDA artifacts from there.

I'd imagine such a predicament isn't unique to the CUDA ecosystem and might occur with multiple-output derivations in general. As a crude workaround my TensorFlow derivation has something like the following:

```
let unsplit_cudatoolkit = cudatoolkit.overrideAttrs (a : rec
    {
        outputs = ["out" "doc"];
        installPhase = ''
            export lib=$out
        '' + a.installPhase;
    });
```

Is there a more idiomatic way to "reunify" multiple-output derivations? Or are derivations downstream expected to be sufficiently flexible to deal with such things?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29575
