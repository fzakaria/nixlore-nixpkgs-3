From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rudof: init at 0.3.56
Date: Fri, 25 Sep 2026 19:33:13 +0000
Message-ID: <566247.rc4107972167@nixpkgs.nixlore.dev>
In-Reply-To: <566247.patch.ab516cb4e007@nixpkgs.nixlore.dev>
References: <566247@nixpkgs.nixlore.dev> <566247.patch.ab516cb4e007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566247#discussion_r4107972167
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260925193313.QeaemLfZJP6pH46ZUPLxQmUxoyVmmhyw4kuMxHJJNKE@z>

> diff --git a/pkgs/by-name/ru/rudof/package.nix b/pkgs/by-name/ru/rudof/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  postInstall = ''
> +    installShellCompletion --cmd rudof \
> +      --bash <($out/bin/rudof completion bash) \
> +      --fish <($out/bin/rudof completion fish) \
> +      --nushell <($out/bin/rudof completion nushell) \
> +      --zsh <($out/bin/rudof completion zsh)
> +  '';

This won't work for cross-compiled builds.  You might want to consider a pattern like [this one](https://github.com/NixOS/nixpkgs/blob/c508844df6c28fa6dabc1b6af70f3ccbd65c5201/pkgs/by-name/no/notation/package.nix#L45-L58), which uses a version of the package that will run on the local machine to generate the completions.
