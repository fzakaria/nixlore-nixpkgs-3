From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gavrasm: init at 4.5
Date: Fri, 24 Jan 2020 11:43:29 +0000
Message-ID: <78217.rc370594293@nixpkgs.nixlore.dev>
In-Reply-To: <78217.patch.757a4c7bb09a@nixpkgs.nixlore.dev>
References: <78217@nixpkgs.nixlore.dev> <78217.patch.757a4c7bb09a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78217#discussion_r370594293
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gavrasm/default.nix b/pkgs/development/compilers/gavrasm/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  
> +  meta = with stdenv.lib; {
> +    homepage = http://www.avr-asm-tutorial.net/gavrasm;
> +    description = "AVR Assembler for ATMEL AVR-Processors";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ mafo ];
> +    platforms = platforms.linux;
> +    inherit version;

What's the point of having meta.version? (The version attribute is already accessible via the derivation.)
