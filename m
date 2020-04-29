From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Wed, 29 Apr 2020 21:53:53 +0000
Message-ID: <85930.rc417635221@nixpkgs.nixlore.dev>
In-Reply-To: <85930.rc417633559@nixpkgs.nixlore.dev>
References: <85930@nixpkgs.nixlore.dev> <85930.rc417633559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930#discussion_r417635221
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

There's a difference between `x86_64` and `x86_64-linux`. `x86_64` contains all `x86_64` platforms (including `x86_64-windows` and `x86_64-genode`), while `x86_64-linux` declares support for ONLY x64 Linux.

`lib.platforms.x86_64-linux` does not exist.
