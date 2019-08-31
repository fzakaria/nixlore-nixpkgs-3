From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udis86: init at 1.7.2
Date: Sat, 31 Aug 2019 14:26:50 +0000
Message-ID: <66099.rc319725747@nixpkgs.nixlore.dev>
In-Reply-To: <66099.rc319724760@nixpkgs.nixlore.dev>
References: <66099@nixpkgs.nixlore.dev> <66099.rc319724760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66099#discussion_r319725747
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/udis86/default.nix b/pkgs/development/tools/udis86/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  configureFlags = [
> +    "--enable-shared"
> +  ];
> +
> +  outputs = [ "bin" "out" "dev" "lib" ];
> +
> +  meta = with stdenv.lib; {

@timor unless you have reason to believe it won't build on our 3 major platforms you can just set to `platforms.all` and the bot will let you know if that isn't the case.
