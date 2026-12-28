From: "otakutyrant" <otakutyrant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipcat: 0.28.0 -> 0.33.0
Date: Mon, 28 Dec 2026 10:53:41 +0000
Message-ID: <608298.rc5073053893@nixpkgs.nixlore.dev>
In-Reply-To: <608298.patch.014d6ccb6a30@nixpkgs.nixlore.dev>
References: <608298@nixpkgs.nixlore.dev> <608298.patch.014d6ccb6a30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608298#discussion_r5073053893
X-GitHub-Login: otakutyrant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228105341.xY1xxlO8alPsCAgZ1EMZfjaDf0VzuUQiB2jCpb7T8AU@z>

> diff --git a/pkgs/by-name/cl/clipcat/package.nix b/pkgs/by-name/cl/clipcat/package.nix
> @@ -3,56 +3,115 @@
> [...]
> -        --zsh  <($out/bin/$cmd completions zsh)
> +  postInstall =
> +    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +      for cmd in clipcatd clipcatctl clipcat-menu clipcat-notify clipcat-gui; do
> +        installShellCompletion --cmd $cmd \
> +          --bash <($out/bin/$cmd completions bash) \
> +          --fish <($out/bin/$cmd completions fish) \
> +          --zsh  <($out/bin/$cmd completions zsh)

Did you forget to add Nushell?
