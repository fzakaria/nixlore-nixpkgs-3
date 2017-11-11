From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-bash-completions: init at 0.1
Date: Sat, 11 Nov 2017 15:11:52 +0000
Message-ID: <31518.rc150385600@nixpkgs.nixlore.dev>
In-Reply-To: <31518.patch.33ab98d684ae@nixpkgs.nixlore.dev>
References: <31518@nixpkgs.nixlore.dev> <31518.patch.33ab98d684ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31518#discussion_r150385600
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nix-bash-completions/default.nix b/pkgs/shells/nix-bash-completions/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/bash-completion/completions
> +    cp _* $out/share/bash-completion/completions
> +  '';
> +
> +  meta = {

Just a note: if attrset had `with stdenv.lib`, you could have omitted it from attributes:

```
meta = with stdenv.lib; {
  license = licenses.bsd3;
  platforms = platforms.all;
  maintainers = with maintainers; [ hedning ];
}
```

If you already know that, nevermind.
