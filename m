From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceres-solver: clean up cmake configuration
Date: Thu, 28 Jun 2018 00:12:31 +0000
Message-ID: <42661.c400869582@nixpkgs.nixlore.dev>
In-Reply-To: <42661@nixpkgs.nixlore.dev>
References: <42661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42661#issuecomment-400869582
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `ceres-solver` does not have to propagate `eigen3`, and this is not how Nixpkgs avoids version conflicts. Why does `colmap` pull in `eigen3_3`? If it does not build with eigen 3.2, then you need to write this in `all-packages.nix`:
```
colmap = callPackage … {
  eigen = eigen3_3;
  ceres-solver = ceres-solver.override {
    eigen = eigen3_3;
  };
}
```
(or switch `ceres-solver` to `eigen3_3` globally, if that does not break anything).
