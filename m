From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault-bin: init at 1.1.3
Date: Tue, 23 Jul 2019 17:55:33 +0000
Message-ID: <65166.rc306453441@nixpkgs.nixlore.dev>
In-Reply-To: <65166.patch.558cdf0e1124@nixpkgs.nixlore.dev>
References: <65166@nixpkgs.nixlore.dev> <65166.patch.558cdf0e1124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65166#discussion_r306453441
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vault/vault-bin.nix b/pkgs/tools/security/vault/vault-bin.nix
> @@ -0,0 +1,28 @@
> [...]
> +    mv vault $out/bin
> +    echo "complete -C $out/bin/vault vault" > $out/share/bash-completion/completions/vault
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://www.vaultproject.io;
> +    description = "A tool for managing secrets, this binary includes the UI";
> +    platforms = platforms.linux;

Please fix platform to only include x86_64-linux, since that's the only package currently being downloaded, or make a conditional fetch based on platform.
