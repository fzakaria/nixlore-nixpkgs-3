From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] any-nix-shell: init at 1.0.0
Date: Fri, 14 Sep 2018 22:31:11 +0000
Message-ID: <46630.rc217857400@nixpkgs.nixlore.dev>
In-Reply-To: <46630.patch.81a2bdd4365d@nixpkgs.nixlore.dev>
References: <46630@nixpkgs.nixlore.dev> <46630.patch.81a2bdd4365d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46630#discussion_r217857400
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/any-nix-shell/default.nix b/pkgs/shells/any-nix-shell/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -r bin $out
> +    wrapProgram $out/bin/any-nix-shell --prefix PATH ":" $out/bin
> +    wrapProgram $out/bin/any-nix-shell-wrapper
> +    wrapProgram $out/bin/nix-shell-info

Why wrap the last two if you don't specify any action?
