From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: use external abc and simplify derivation
Date: Sat, 01 Feb 2020 15:11:45 +0000
Message-ID: <79007.rc373784783@nixpkgs.nixlore.dev>
In-Reply-To: <79007.rc373778821@nixpkgs.nixlore.dev>
References: <79007@nixpkgs.nixlore.dev> <79007.rc373778821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79007#discussion_r373784783
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
> @@ -1,75 +1,65 @@
> [...]
>    '';
>  
>    doCheck = true;
>    checkInputs = [ verilog ];
> -  # checkPhase defaults to VERBOSE=y, which gets passed down to abc,
> -  # which then does $(VERBOSE)gcc, which then complains about not
> -  # being able to find ygcc. Life is pain.
> -  checkFlags = [ " " ];

Right, sorry, seems I haven't yet woken up today >.<
