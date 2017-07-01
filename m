From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python2Packages.protobuf3_2 build is failing
Date: Sat, 01 Jul 2017 14:56:01 +0000
Message-ID: <27016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27016
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
A test for `python2Packages.protobuf3_2` is failing:

```
testMergeFrom (google.protobuf.internal.message_test.Proto3Test) ... /nix/store/bl48w7h24n6379fa200yv60n4pwynd9c-stdenv/setup: line 918:
  556 Segmentation fault /nix/store/frnm6ahmm6kzlh7sqrn09hdkkfyy9q39-python-2.7.13/bin/python2.7 nix_run_setup.py test
```

Bisecting proved the culprit is 1856119466211694ff15e20a8472ca68c4a3c4a6. `protobuf` depends on `gflags` indirectly via `google_apputils`.

I'm not sure what to do here: disable the tests or downgrade gflags?

@FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27016
