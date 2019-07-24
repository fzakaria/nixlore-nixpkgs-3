From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault-bin: init at 1.1.3
Date: Wed, 24 Jul 2019 10:10:07 +0000
Message-ID: <65166.rc306732992@nixpkgs.nixlore.dev>
In-Reply-To: <65166.rc306453441@nixpkgs.nixlore.dev>
References: <65166@nixpkgs.nixlore.dev> <65166.rc306453441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65166#discussion_r306732992
X-GitHub-Login: PsyanticY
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

I would like some direction on how to do that (conditional fetch)  since i couldn't really find any examples in nixpkgs  (updated the platform to `x86_64-linux` for now)
