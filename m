From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome-terminal: init
Date: Tue, 20 Aug 2019 00:38:11 +0000
Message-ID: <66990.rc315466381@nixpkgs.nixlore.dev>
In-Reply-To: <66990.rc315465146@nixpkgs.nixlore.dev>
References: <66990@nixpkgs.nixlore.dev> <66990.rc315465146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66990#discussion_r315466381
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnome-terminal.nix b/nixos/modules/programs/gnome-terminal.nix
> @@ -0,0 +1,72 @@
> [...]
> +      systemd.packages = [ pkgs.gnome3.gnome-terminal ];
> +
> +      # Bash is default
> +      programs.bash.vteIntegration = true;
> +    })
> +
> +    (mkIf config.programs.bash.vteIntegration {
> +      programs.bash.interactiveShellInit = vteInitSnippet;

> The user already controls whether bash or zsh is enabled with programs.{bash,zsh}.enable

Right, so even if `zsh` isn't enabled  `programs.zsh.interactiveShellInit` doesn't do anything unneeded.

However I feel like this would be slightly dissonant with the `programs.{bash,zsh}` interfaces, we could eliminate one extra option but I don't think `programs.shell.*` would have any more use.
