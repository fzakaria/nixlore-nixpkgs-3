From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dux-edit: init at 2.2.1
Date: Sat, 19 Dec 2026 16:23:00 +0000
Message-ID: <604582.rc4988769591@nixpkgs.nixlore.dev>
In-Reply-To: <604582.rc4987692935@nixpkgs.nixlore.dev>
References: <604582@nixpkgs.nixlore.dev> <604582.rc4987692935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604582#discussion_r4988769591
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dux-edit/package.nix b/pkgs/by-name/du/dux-edit/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +      --replace-fail /usr/bin/dedit $out/libexec/dedit
> +  ''
> +  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd dedit \
> +      --bash <($out/bin/dedit completion bash) \
> +      --fish <($out/bin/dedit completion fish) \
> +      --zsh <($out/bin/dedit completion zsh)
> +  '';

Thanks for the reference! I looked through your WezTerm implementation and understand the approach you're suggesting.

However, I'd prefer to keep the current implementation consistent with the other Dux packages and the [Nixpkgs documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/installShellFiles.section.md).

Installing the completion scripts doesn't require the respective shells to be installed, and all three scripts combined amount to approximately 33 KB. Making them individually configurable through package overrides could also result in unnecessary local rebuilds and reduce binary cache reuse.

Given the limited benefit, I'd prefer to keep the completions enabled by default without introducing additional module options.
