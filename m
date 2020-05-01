From: "cust0dian-old" <cust0dian-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxinator: 1.1.4 -> 2.0.0
Date: Fri, 01 May 2020 14:55:18 +0000
Message-ID: <86334.rc418577506@nixpkgs.nixlore.dev>
In-Reply-To: <86334.patch.7259b4ce1211@nixpkgs.nixlore.dev>
References: <86334@nixpkgs.nixlore.dev> <86334.patch.7259b4ce1211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86334#discussion_r418577506
X-GitHub-Login: cust0dian-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmuxinator/default.nix b/pkgs/tools/misc/tmuxinator/default.nix
> @@ -37,6 +37,12 @@ buildRubyGem rec {
>  
>    propagatedBuildInputs = [ erubis thor xdg ];
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    installShellCompletion $GEM_HOME/gems/${gemName}-${version}/completion/tmuxinator.{bash,zsh,fish}

Not 100% sure getting to gem source via `$GEM_HOME/gems/${gemName}-${version}/` is _the_ way to do it (decided to use this approach as I've seen it in other places)
