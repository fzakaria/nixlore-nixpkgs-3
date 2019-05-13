From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: refactor
Date: Mon, 13 May 2019 11:30:40 +0000
Message-ID: <60664.rc283301821@nixpkgs.nixlore.dev>
In-Reply-To: <60664.rc280287640@nixpkgs.nixlore.dev>
References: <60664@nixpkgs.nixlore.dev> <60664.rc280287640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60664#discussion_r283301821
X-GitHub-Login: deliciouslytyped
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

Shouldn't it? I think I wrote this when I wasn't so good at nix.
I guess at the time this was providing me with the setup hook, which I now call manually in jdkWrapper, making this unnecessary?
