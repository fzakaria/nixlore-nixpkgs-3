From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Tue, 30 Oct 2018 09:49:17 +0000
Message-ID: <20649.c434236041@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-434236041
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm not wrong, when first installing the package it get precompiled to the .julia/compiled/v*/[hash?].ji file that is immutable.
```bash

ls ~/.julia/compiled/v1.0/*                                                   ~/memories/inbox 
/home/IITaudio/.julia/compiled/v1.0/AccurateArithmetic:                                         
Z6zAA.ji                                                                                        
                                                                                                
/home/IITaudio/.julia/compiled/v1.0/Arpack:                                                     
X5VZL.ji                                                                                        

/home/IITaudio/.julia/compiled/v1.0/Arrow:
QnF3w.ji

/home/IITaudio/.julia/compiled/v1.0/AssetRegistry:
2sUPq.ji

/home/IITaudio/.julia/compiled/v1.0/BenchmarkTools:
ZXPQo.ji

/home/IITaudio/.julia/compiled/v1.0/BinaryProvider:
ek6VZ.ji

/home/IITaudio/.julia/compiled/v1.0/BinDeps:
iBhbp.ji
```

We would just need to install them with nix, call julia to precompile them, (check the output is reproducible) and add the path to DEPOT_PATH
