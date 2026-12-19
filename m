From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dux-edit: init at 2.2.1
Date: Sat, 19 Dec 2026 11:52:50 +0000
Message-ID: <604582.rc4987692935@nixpkgs.nixlore.dev>
In-Reply-To: <604582.patch.0151fff067cd@nixpkgs.nixlore.dev>
References: <604582@nixpkgs.nixlore.dev> <604582.patch.0151fff067cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604582#discussion_r4987692935
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219115250.JmSXQDwfjzuwyfegTB5CUcH1JZ-3YoL5iaNrONToABU@z>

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

Since you’re writing a NixOS module for dux-edit anyway, you could also make the shell completion configurable. Some people might only have one—or even none—of the shells in question installed on their machine. You can orientate at my [current pull request](https://github.com/NixOS/nixpkgs/pull/599780/changes/c7bfe07bdf054a61c03c5e5a9cca5e00ea8798f3).
