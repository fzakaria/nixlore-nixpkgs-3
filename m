From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] purple-ssh: init at 3.35.0
Date: Sun, 06 Dec 2026 22:40:04 +0000
Message-ID: <587566.rc4819239409@nixpkgs.nixlore.dev>
In-Reply-To: <587566.patch.da45f1709211@nixpkgs.nixlore.dev>
References: <587566@nixpkgs.nixlore.dev> <587566.patch.da45f1709211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587566#discussion_r4819239409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206224004.sx8eE4fvhZry3PG8gYMWJQx4mzgXoPod5mRJZjqPbXY@z>

> diff --git a/pkgs/by-name/pu/purple-ssh/package.nix b/pkgs/by-name/pu/purple-ssh/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +      --zsh <($out/bin/purple --completions zsh)
> +  '';
> +
> +  # ssh, scp, ssh-keygen and ssh-add are used for every core action and are a
> +  # declared runtime dependency upstream. tmux, lsof, container runtimes,
> +  # vault and cloud CLIs stay user-provided.
> +  postFixup = ''
> +    wrapProgram $out/bin/purple --prefix PATH : ${lib.makeBinPath [ openssh ]}

We should use suffix here, the user might have an ssh already.
