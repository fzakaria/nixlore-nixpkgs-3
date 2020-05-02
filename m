From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Sat, 02 May 2020 17:38:59 +0000
Message-ID: <75827.c622988899@nixpkgs.nixlore.dev>
In-Reply-To: <75827@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#issuecomment-622988899
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe you should also set `lapack` to use `mkl` in your overlay.  Regardless of whether `pytorch` needs it, other packages in the stack do:

```nix
# in test.nix
with (import ./.  {
  config.allowUnfree = true;
  overlays = [(self: super: {
    blas = super.blas.override {
      blasProvider = super.mkl;
    };    
    lapack = super.lapack.override {
      lapackProvider = super.mkl;
    };
  })];
});

mkShell {
  buildInputs = [(python37.withPackages (ps: with ps; [ pytorch ]))];
}
```
