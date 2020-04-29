From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Wed, 29 Apr 2020 22:08:17 +0000
Message-ID: <85930.rc417641743@nixpkgs.nixlore.dev>
In-Reply-To: <85930.rc417633559@nixpkgs.nixlore.dev>
References: <85930@nixpkgs.nixlore.dev> <85930.rc417633559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930#discussion_r417641743
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dotnet-modules/python-language-server/default.nix b/pkgs/development/dotnet-modules/python-language-server/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +  dontStrip = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Microsoft Language Server for Python";
> +    homepage = "https://github.com/microsoft/python-language-server";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ thomasjm ];
> +    platforms = [ "x86_64-linux" ];

Yep, leave as-is.

If you run `lib.platforms.x86_64` in the repl, you'll see a list of strings that includes `"x86_64-linux"` -- so it's the same as writing `platforms = [ "x86_64-linux" "x86_64-windows" ... ];` in the case where all those platforms are (most likely) supported.
