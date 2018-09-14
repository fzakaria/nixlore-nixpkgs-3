From: "haslersn" <haslersn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] any-nix-shell: init at 1.0.0
Date: Fri, 14 Sep 2018 22:39:20 +0000
Message-ID: <46630.rc217858464@nixpkgs.nixlore.dev>
In-Reply-To: <46630.rc217857400@nixpkgs.nixlore.dev>
References: <46630@nixpkgs.nixlore.dev> <46630.rc217857400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46630#discussion_r217858464
X-GitHub-Login: haslersn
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

They are bash scripts and wrapping them causes them to find bash.
