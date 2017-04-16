From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dale: init at 20170416
Date: Sun, 16 Apr 2017 07:41:20 +0000
Message-ID: <24941.rc111679908@nixpkgs.nixlore.dev>
In-Reply-To: <24941.patch.da9a147b7bf8@nixpkgs.nixlore.dev>
References: <24941@nixpkgs.nixlore.dev> <24941.patch.da9a147b7bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24941#discussion_r111679908
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dale/default.nix b/pkgs/development/compilers/dale/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  buildInputs = [ cmake libffi llvm_35 ] ++
> +                stdenv.lib.optional with_tests perl;
> +
> +  enableParallelBuilding = true;
> +
> +  postBuild = if with_tests then "make tests" else "";
> +
> +  with_tests = false;  # 'cause failed

We have already `doCheck` and `checkPhase` for this purpose.
