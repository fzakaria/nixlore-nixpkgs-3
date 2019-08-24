From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow changing xdg-user-dirs with environment.etc
Date: Sat, 24 Aug 2019 16:08:31 +0000
Message-ID: <67389.rc317366424@nixpkgs.nixlore.dev>
In-Reply-To: <67389.rc317365878@nixpkgs.nixlore.dev>
References: <67389@nixpkgs.nixlore.dev> <67389.rc317365878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67389#discussion_r317366424
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
> @@ -21,6 +21,7 @@ in
>          PAGER = mkDefault "less -R";
>          EDITOR = mkDefault "nano";
>          XCURSOR_PATH = [ "$HOME/.icons" ];
> +        XDG_CONFIG_DIRS = [ "/etc/xdg" ]; # needs to be before profile-relative paths to allow changes through environment.etc

Does not the need to be first already imply the precedence relation? If you come up with a clearer comment, feel free to change it.
