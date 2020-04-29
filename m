From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Wed, 29 Apr 2020 21:50:14 +0000
Message-ID: <85930.rc417633559@nixpkgs.nixlore.dev>
In-Reply-To: <85930.patch.5db5f2fc4e5f@nixpkgs.nixlore.dev>
References: <85930@nixpkgs.nixlore.dev> <85930.patch.5db5f2fc4e5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930#discussion_r417633559
X-GitHub-Login: drewrisinger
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

```suggestion
    platforms = platforms.x86_64-linux;
```
This technically evaluates correctly, but usually it is formatted as suggestion.
See e.g.
https://github.com/NixOS/nixpkgs/blob/c669d2991b9b6242c3a333c19ee5b6f9119f0b85/pkgs/applications/science/biology/last/default.nix#L28
