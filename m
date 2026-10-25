From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Sun, 25 Oct 2026 15:05:40 +0000
Message-ID: <576743.rc4371280407@nixpkgs.nixlore.dev>
In-Reply-To: <576743.rc4371095806@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.rc4371095806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r4371280407
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025150540.QRt7xq9LpM91vf4ZSRBzo_gR31NkXxQqyDiGiTV8Wpk@z>

> diff --git a/pkgs/by-name/mi/mitos/package.nix b/pkgs/by-name/mi/mitos/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  paths = [ mitos-unwrapped ];
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  postBuild = ''
> +    wrapProgram $out/bin/ms --set MITOS_RUNTIME "${grammarsRuntime}"

I had this in my first tries however, mitos always checks `~/.config/mitos/runtime` first, and `MITOS_RUNTIME` only adds one more folder to search. The Nix grammars only live in the folder the wrapper points to, so with `--set-default` any `MITOS_RUNTIME` already set in your shell would quietly win, and mitos would lose its grammars. Im pretty sure this is why Helix uses `--set`. Or do you know a reason why we should add it anyways?
