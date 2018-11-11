From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinx: 1.7.9 -> 1.8.2
Date: Sun, 11 Nov 2018 15:29:39 +0000
Message-ID: <48841.c437679764@nixpkgs.nixlore.dev>
In-Reply-To: <48841@nixpkgs.nixlore.dev>
References: <48841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48841#issuecomment-437679764
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh bisecting shows that c1e003ff2f8a43189d48b7194ec8556aa3d88641 (reduce amount of warnings when building with `buildPhyton`) broke the cython build. They test some verbose output. Example failures:

```
----------------------------------------------------------------------
File "/build/Cython-0.29/TEST_TMP/0/run/c/cdivision_CEP_516/cdivision_CEP_516.so", line ?, in cdivision_CEP_516.__test__.complex_ex>
Failed example:
    complex_expression(-150, 20, 19, -7)
Expected:
    verbose_call(20)
    division with oppositely signed operands, C and Python semantics differ
    verbose_call(19)
    division with oppositely signed operands, C and Python semantics differ
    -2
Got:
    verbose_call(20)
    division with oppositely signed operands, C and Python semantics differ
    verbose_call(19)
    -2
```

```
Failed example:
    div_int_c_warn(-17, 10)
Expected:
    division with oppositely signed operands, C and Python semantics differ
    -1
Got:
    -1
```
