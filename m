From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspellWithDicts: create derivation with aspell and selected dictionaries
Date: Fri, 16 Jun 2017 12:02:58 +0000
Message-ID: <26622.rc122426218@nixpkgs.nixlore.dev>
In-Reply-To: <26622.rc122425668@nixpkgs.nixlore.dev>
References: <26622@nixpkgs.nixlore.dev> <26622.rc122425668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26622#discussion_r122426218
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aspell/aspell-with-dicts.nix b/pkgs/development/libraries/aspell/aspell-with-dicts.nix
> @@ -0,0 +1,31 @@
> [...]
> +in buildEnv {
> +  name = "aspell-env";
> +  paths = dicts ++ [ aspell ];
> +  buildInputs = [ makeWrapper ];
> +  postBuild = ''
> +#     wrapProgram $out/bin/aspell --set ASPELL_CONF "data-dir $out/lib/aspell"
> +    # We cannot simply use wrapProgram because we're not allowed to modify items in $out/bin
> +    unlink $out/bin

ah, of course, removing individual items with `rm` doesn't work because the directory containing them is a symbolic link itself. I actually hadn't tried using `rm` on symbolic link to `/bin`.
