From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cura: weird non-deterministic corruption of larger meshes
Date: Sat, 20 Apr 2019 10:00:27 +0000
Message-ID: <59901.c485083183@nixpkgs.nixlore.dev>
In-Reply-To: <59901@nixpkgs.nixlore.dev>
References: <59901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59901#issuecomment-485083183
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently there is an issue with OpenBLAS after all.  The problem goes away if I disable OpenMP support in `openblas.nix`:
```nix
USE_OPENMP = false;
```

@ttuegel @markuskowa @dtzWill Any ideas what is going on here?  Can we just disable OpenMP in OpenBLAS?
