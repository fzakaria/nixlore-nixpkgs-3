From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctrtool: init at 0.15
Date: Fri, 10 May 2019 11:09:42 +0000
Message-ID: <56402.rc282841294@nixpkgs.nixlore.dev>
In-Reply-To: <56402.patch.006d4b0c5446@nixpkgs.nixlore.dev>
References: <56402@nixpkgs.nixlore.dev> <56402.patch.006d4b0c5446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56402#discussion_r282841294
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/ctrtool/default.nix b/pkgs/tools/archivers/ctrtool/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  installPhase = "
> +    mkdir $out/bin -p
> +    cp ctrtool $out/bin/ctrtool
> +  ";
> +
> +  meta = with stdenv.lib; {

Missing `meta.platforms`
