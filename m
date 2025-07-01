From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request intel oneapi
Date: Tue, 01 Jul 2025 15:51:33 +0000
Message-ID: <74148.c3024601174@nixpkgs.nixlore.dev>
In-Reply-To: <74148@nixpkgs.nixlore.dev>
References: <74148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74148#issuecomment-3024601174
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bzizou 

> I created a NUR package for OneAPI: https://github.com/Gricad/nur-packages/blob/master/pkgs/intel/oneapi.nix
one 

I see that you compile 2 different programs in one derivation, could you seperate oneapi base kit from oneapi HPC Kit? Nix packages should be granular. Also, I see far too many build inputs `installPhase` adjustments and `postFixup`, most likely you dont need 90% of those things: I was able to manually download the latest OneAPI Basekit on my NixOS, without being in any specific nix shell and able to compile/run `whisper.cpp` and `llama.cpp` with it(for compilation I built a nix shell), so it should rather most likely be a fetch and running a bash script, perhaps output is bit noisy and can be surpressed.

> My intel-oneapi package needs to be compiled with "sandbox=false", I have to investigate to fix this; but I'm wondering what else could prevent it from going one day into the official nixpkgs repository...

Thank you for your work regardless @bzizou, I might create a PR on nixpkgs for the oneAPI Base Toolkit based on some of your recipe.
