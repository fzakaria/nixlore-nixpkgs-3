From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micronaut init at 1.2.1
Date: Sun, 08 Sep 2019 12:30:30 +0000
Message-ID: <68263.rc322007464@nixpkgs.nixlore.dev>
In-Reply-To: <68263.patch.b973a8e0d019@nixpkgs.nixlore.dev>
References: <68263@nixpkgs.nixlore.dev> <68263.patch.b973a8e0d019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68263#discussion_r322007464
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/micronaut/default.nix b/pkgs/development/tools/micronaut/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  nativeBuildInputs = [makeWrapper];
> +  installPhase = ''
> +    rm bin/mn.bat
> +    cp -r . $out
> +    wrapProgram $out/bin/mn \
> +      --prefix JAVA_HOME : ${jdk} 
> +  '';
> +    meta = with stdenv.lib; {

The `meta` block has indentation of 4. Please make it 2 like the rest of `mkDerivation` block
