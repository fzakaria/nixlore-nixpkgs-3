From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pypy: 5.8 -> 5.9
Date: Tue, 21 Nov 2017 19:31:54 +0000
Message-ID: <31903.rc152378873@nixpkgs.nixlore.dev>
In-Reply-To: <31903.patch.17a0c803552a@nixpkgs.nixlore.dev>
References: <31903@nixpkgs.nixlore.dev> <31903.patch.17a0c803552a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31903#discussion_r152378873
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/pypy/2.7/default.nix b/pkgs/development/interpreters/python/pypy/2.7/default.nix
> @@ -20,128 +21,135 @@ let
> [...]
> +
> +  hardeningDisable = stdenv.lib.optional stdenv.isi686 "pic";
> +
> +  C_INCLUDE_PATH = stdenv.lib.makeSearchPathOutput "dev" "include" buildInputs;
> +  LIBRARY_PATH = stdenv.lib.makeLibraryPath buildInputs;
> +  LD_LIBRARY_PATH = stdenv.lib.makeLibraryPath (stdenv.lib.filter (x : x.outPath != stdenv.cc.libc.outPath or "") buildInputs);
> +
> +  patches = [

Sorry for the line noise. I also had to update this patch. I probably should split up indentation and update into two commits.
