From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] BLAS/LAPACK fix fallout from #83888
Date: Fri, 22 Jan 2021 00:17:27 +0000
Message-ID: <85636.c765025081@nixpkgs.nixlore.dev>
In-Reply-To: <85636@nixpkgs.nixlore.dev>
References: <85636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85636#issuecomment-765025081
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I have the same question as @tbenst. Due to https://github.com/NixOS/nixpkgs/issues/104026 I need to force R use OpenBlas while keeping the rest of the system default to MKL. After few unsuccessful attempts I ended up with this which appears to be working:
```
 R = super.R.override {
    blas = super.blas.override { blasProvider = super.openblasCompat; };
    lapack = super.lapack.override { lapackProvider = super.openblasCompat; };
 };
```
Is that the right approach?
