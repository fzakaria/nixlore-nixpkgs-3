From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.rpy2: 2.9.5 -> 3.2.2
Date: Sat, 30 Nov 2019 02:38:05 +0000
Message-ID: <74537.r324874361@nixpkgs.nixlore.dev>
In-Reply-To: <74537@nixpkgs.nixlore.dev>
References: <74537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74537#pullrequestreview-324874361
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this does seem to cause a regression with sage:

```
builder for '/nix/store/ss4rkx5p5aciz5nidlrzr088y00951br-sage-tests-8.9.drv' failed with exit code 1; last 10 log lines:
  sage -t --long /nix/store/62xwy4d6055qshylxl7n63idga66d96b-sage-src-8.9/src/sage/schemes/elliptic_curves/ell_rational_field.py
      [847 tests, 132.16 s]
  sage -t --long /nix/store/62xwy4d6055qshylxl7n63idga66d96b-sage-src-8.9/src/sage/rings/function_field/function_field.py
      [750 tests, 211.04 s]
  ----------------------------------------------------------------------
  sage -t --long /nix/store/62xwy4d6055qshylxl7n63idga66d96b-sage-src-8.9/src/sage/matrix/matrix_space.py  # 1 doctest failed
  ----------------------------------------------------------------------
  Total time for all tests: 652.0 seconds
      cpu time: 10508.3 seconds
      cumulative wall time: 13614.3 seconds
cannot build derivation '/nix/store/4i6b3xy9yh0frl6zakibjm83wxz7l2iz-sage-8.9.drv': 1 dependencies couldn't be built
```
