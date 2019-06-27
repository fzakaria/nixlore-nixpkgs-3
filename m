From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mathematica: 11.3.0 -> 12.0.0
Date: Thu, 27 Jun 2019 16:01:05 +0000
Message-ID: <63843.rc298253015@nixpkgs.nixlore.dev>
In-Reply-To: <63843.patch.fcd78072ef27@nixpkgs.nixlore.dev>
References: <63843@nixpkgs.nixlore.dev> <63843.patch.fcd78072ef27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63843#discussion_r298253015
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +    libSM
> +  ]);
> +
> +  ldpath = stdenv.lib.makeLibraryPath buildInputs
> +    + stdenv.lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux")
> +      (":" + stdenv.lib.makeSearchPathOutput "lib" "lib64" buildInputs);
> +
> +  phases = "unpackPhase installPhase fixupPhase";

Can we remove this? Build phase can be disabled with
```dontBuild = true;```
