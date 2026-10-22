From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitos: init at 0.4.0
Date: Thu, 22 Oct 2026 15:32:33 +0000
Message-ID: <576743.rc4350308440@nixpkgs.nixlore.dev>
In-Reply-To: <576743.rc4349975456@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.rc4349975456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r4350308440
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022153233.LLeuGuGfakmYXRaTU9Ep3FQxgJd9fHFA5DOMM6XNxwg@z>

> diff --git a/pkgs/by-name/mi/mitos/package.nix b/pkgs/by-name/mi/mitos/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +      # disable fetching and building of tree-sitter grammars in the term build.rs
> +      MITOS_DISABLE_AUTO_GRAMMAR_BUILD = "1";
> +      MITOS_DEFAULT_RUNTIME = defaultRuntimeDir;
> +    };
> +
> +    postInstall = ''
> +      installShellCompletion contrib/completion/ms.{bash,fish,zsh}
> +      install -Dm644 contrib/Mitos.desktop -t $out/share/applications

I didnt know about `copyDesktopItems`. But it is not for entries generated with makeDesktopItem?. Upstream already ships `contrib/Mitos.desktop`, so installing it directly avoids duplicating it and stays in sync, like helix-unwrapped does.
