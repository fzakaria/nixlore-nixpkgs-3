From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome-terminal: init
Date: Tue, 20 Aug 2019 00:30:07 +0000
Message-ID: <66990.rc315465146@nixpkgs.nixlore.dev>
In-Reply-To: <66990.patch.4a46140d29bd@nixpkgs.nixlore.dev>
References: <66990@nixpkgs.nixlore.dev> <66990.patch.4a46140d29bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66990#discussion_r315465146
X-GitHub-Login: infinisil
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

How about just a single `programs.shell.vteIntegration` (or so) which then does
```nix
mkIf vteIntegration {
  programs.bash.interactiveShellInit = vteInitSnippet;
  programs.zsh.interactiveShellInit = vteInitSnippet;
}
```

The user already controls whether bash or zsh is enabled with `programs.{bash,zsh}.enable`
