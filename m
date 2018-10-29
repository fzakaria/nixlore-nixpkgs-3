From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autojump: new program.autojump.enable flag to automatically load autojump
Date: Mon, 29 Oct 2018 04:42:20 +0000
Message-ID: <47334.rc228799963@nixpkgs.nixlore.dev>
In-Reply-To: <47334.patch.cd8ffef01b46@nixpkgs.nixlore.dev>
References: <47334@nixpkgs.nixlore.dev> <47334.patch.cd8ffef01b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47334#discussion_r228799963
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/autojump.nix b/nixos/modules/programs/autojump.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    environment.pathsToLink = [ "/share/autojump" ];
> +    environment.systemPackages = [ pkgs.autojump ];
> +
> +    programs.bash.interactiveShellInit = "source ${pkgs.autojump}/share/autojump/autojump.bash"; 
> +    programs.zsh.interactiveShellInit = mkIf prg.zsh.enable "source ${pkgs.autojump}/share/autojump/autojump.zsh";
> +    programs.fish.interactiveShellInit = mkIf prg.fish.enable "source ${pkgs.autojump}/share/autojump/autojump.fish";

I can confirm this didn't break anything for me and my `fish`, but I'm pretty sure this line is redunant and unnecessary. Maybe someone else can chime in.
