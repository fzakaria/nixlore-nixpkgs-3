From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imag: init at 0.10.1
Date: Wed, 27 May 2020 13:01:41 +0000
Message-ID: <89016.rc431100624@nixpkgs.nixlore.dev>
In-Reply-To: <89016.patch.d5b0454f4393@nixpkgs.nixlore.dev>
References: <89016@nixpkgs.nixlore.dev> <89016.patch.d5b0454f4393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89016#discussion_r431100624
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/imag/default.nix b/pkgs/applications/misc/imag/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  '';
> +
> +  preFixup = ''
> +    mkdir -p "$out/share/"{bash-completion/completions,fish/vendor_completions.d,zsh/site-functions}
> +    cp target/imag.bash "$out/share/bash-completion/completions/"
> +    cp target/imag.fish "$out/share/fish/vendor_completions.d/"
> +    cp target/_imag     "$out/share/zsh/site-functions/"
> +  '';

```suggestion
  postInstall = ''
    installShellCompletion target/imag.{bash,fish} --zsh target/_imag
  '';
```

Also add `installShellFiles` to derivation arguments and `nativeBuildInputs`.
