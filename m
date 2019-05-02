From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: refactor
Date: Thu, 02 May 2019 04:54:27 +0000
Message-ID: <60664.rc280288812@nixpkgs.nixlore.dev>
In-Reply-To: <60664.patch.a1f6aacba022@nixpkgs.nixlore.dev>
References: <60664@nixpkgs.nixlore.dev> <60664.patch.a1f6aacba022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60664#discussion_r280288812
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/lib/ghidra.nix b/pkgs/tools/security/ghidra/lib/ghidra.nix
> @@ -0,0 +1,67 @@
> [...]
> +  lib = pkgs.lib;
> +in
> +
> +  stdenv.mkDerivation {
> +    name = "ghidra-9.0";
> +
> +    src = fetchurl {
> +      url = https://ghidra-sre.org/ghidra_9.0_PUBLIC_20190228.zip;

Ghidra 9.0.0 has several security vulnerabilities. You may want to update to 9.0.2 while you're at it. IIRC, I did it before and it was not much of a problem, but I would rather not make a pull request now because I don't want to subject you to merge conflicts
