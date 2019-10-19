From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symbiyosys: add smt solver backends as optional deps
Date: Sat, 19 Oct 2019 21:02:52 +0000
Message-ID: <71402.c544197066@nixpkgs.nixlore.dev>
In-Reply-To: <71402@nixpkgs.nixlore.dev>
References: <71402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71402#issuecomment-544197066
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally feel like it's best to not do dependency injection for the solver backends, especially because a download or build of all of them is going to add a lot to the already large toolchain download (nextpnr might need splitting up when it gains Xilinx 7 Series support, as it's already a pretty large download).

I used to have the toolchain injected into `python3Packages.nmigen`, but eventually concluded that a build tool that calls out to external tools should probably not inject dependencies for all the tools it could be used to invoke; it's more appropriate to inject those dependencies either at the application level (as is done in [`glasgow`](https://github.com/NixOS/nixpkgs/blob/ce60639c254335792c9b81d400121442b1242d69/pkgs/development/python-modules/glasgow/default.nix)) or include the appropriate other tools along with the build tool in the derivation inputs.

That said, I wouldn't mind too much depending on just `yices` (the "preferred" backend, AIUI) and including it in `propagatedBuildInputs` by default, as it would make the common use-case work out of the box without adding unduly to the build/download weight.
