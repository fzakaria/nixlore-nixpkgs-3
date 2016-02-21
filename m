From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy fails to build on newer CPUs (due to current openblas 0.2.14 dependency)
Date: Sun, 21 Feb 2016 14:08:23 +0000
Message-ID: <13163.c186828147@nixpkgs.nixlore.dev>
In-Reply-To: <13163@nixpkgs.nixlore.dev>
References: <13163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13163#issuecomment-186828147
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try with 2.15 yourself?

We could also go back to Atlast + Lapack. It would mean changing 
https://github.com/NixOS/nixpkgs/blob/dc3a1bff576cd73ff7043c113d722842ec360f40/pkgs/development/python-modules/numpy.nix#L22
and the same line in `scipy.nix`. And of course 
https://github.com/NixOS/nixpkgs/blob/dc3a1bff576cd73ff7043c113d722842ec360f40/pkgs/top-level/python-packages.nix#L12805
