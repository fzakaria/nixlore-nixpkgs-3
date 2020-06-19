From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add dunst service
Date: Fri, 19 Jun 2020 16:32:51 +0000
Message-ID: <58209.rc442939239@nixpkgs.nixlore.dev>
In-Reply-To: <58209.patch.96440760a5ec@nixpkgs.nixlore.dev>
References: <58209@nixpkgs.nixlore.dev> <58209.patch.96440760a5ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58209#discussion_r442939239
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/dunst.nix b/nixos/modules/services/x11/dunst.nix
> @@ -0,0 +1,137 @@
> [...]
> +        a different name for the rule.
> +      '';
> +    });
> +
> +    systemd.user.services.dunst.serviceConfig.ExecStart = [ "" "${pkgs.dunst}/bin/dunst ${escapeShellArgs dunst-args}" ];
> +    # [ "" ... ] is needed to overwrite the ExecStart directive from the upstream service file
> +
> +    systemd.packages = [ pkgs.dunst ];

Does it need to be installed for the user?
