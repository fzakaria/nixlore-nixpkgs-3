From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmer: init at 0.13.0
Date: Thu, 09 Jan 2020 20:20:58 +0000
Message-ID: <77363.rc364942185@nixpkgs.nixlore.dev>
In-Reply-To: <77363.patch.ca46ed0c02e5@nixpkgs.nixlore.dev>
References: <77363@nixpkgs.nixlore.dev> <77363.patch.ca46ed0c02e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77363#discussion_r364942185
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasmer/default.nix b/pkgs/development/interpreters/wasmer/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = version;
> +    sha256 = "045pldbgfbcv8071qs856sh9fpyzpyr5ybnsxswkyy2xsczi2xa8";
> +    fetchSubmodules = true;
> +  };
> +
> +  cargoSha256 = "1gydvj9f62qf1cfwpjrjcg3cwvh0byj91wnmid2flj2if5mnij9d";
> +
> +  nativeBuildInputs = [ cmake llvmPackages.libclang openssl pkgconfig ];

why is openssl needed? for the command line tool?
