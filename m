From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: refactor
Date: Mon, 13 May 2019 16:04:44 +0000
Message-ID: <60664.rc283420917@nixpkgs.nixlore.dev>
In-Reply-To: <60664.rc280287640@nixpkgs.nixlore.dev>
References: <60664@nixpkgs.nixlore.dev> <60664.rc280287640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60664#discussion_r283420917
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/lib/ghidra.nix b/pkgs/tools/security/ghidra/lib/ghidra.nix
> @@ -0,0 +1,67 @@
> [...]
> +    # For autoPatchelf
> +    buildInputs = [
> +      stdenv.cc.cc.lib
> +      pam
> +      ];
> +
> +    propagatedBuildInputs = [
> +      jdk

Yes. I don't see why derivations that receive ghidra as build input also need access to the same jdk binary. The wrapper ensures that java can be found at runtime.
