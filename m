From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cocotb: init at 1.2.0
Date: Thu, 17 Oct 2019 15:57:26 +0000
Message-ID: <71288.rc336090783@nixpkgs.nixlore.dev>
In-Reply-To: <71288.patch.2924904d95e9@nixpkgs.nixlore.dev>
References: <71288@nixpkgs.nixlore.dev> <71288.patch.2924904d95e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71288#discussion_r336090783
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cocotb/default.nix b/pkgs/development/python-modules/cocotb/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    export PATH=$out/bin:$PATH
> +    make test
> +  '';
> +
> +  meta = {
> +    description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
> +    homepage = https://github.com/cocotb/cocotb;
> +    license = stdenv.lib.licenses.bsd;

should be `stdenv.lib.licenses.bsd3`
