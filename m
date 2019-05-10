From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctrtool: init at 0.15
Date: Fri, 10 May 2019 11:05:58 +0000
Message-ID: <56402.rc282840320@nixpkgs.nixlore.dev>
In-Reply-To: <56402.patch.006d4b0c5446@nixpkgs.nixlore.dev>
References: <56402@nixpkgs.nixlore.dev> <56402.patch.006d4b0c5446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56402#discussion_r282840320
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/ctrtool/default.nix b/pkgs/tools/archivers/ctrtool/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  installPhase = "
> +    mkdir $out/bin -p
> +    cp ctrtool $out/bin/ctrtool
> +  ";
> +
> +  meta = with stdenv.lib; {
> +    license = licenses.mit;
> +    description = "tool to extract data from a 3ds rom";

> Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does. 

I would suggest `description = "A tool to extract data from a 3ds rom";`
