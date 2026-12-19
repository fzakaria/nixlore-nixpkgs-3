From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dux-edit: init at 2.2.1
Date: Sat, 19 Dec 2026 16:49:25 +0000
Message-ID: <604582.rc4988878803@nixpkgs.nixlore.dev>
In-Reply-To: <604582.patch.32a6e99614d0@nixpkgs.nixlore.dev>
References: <604582@nixpkgs.nixlore.dev> <604582.patch.32a6e99614d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604582#discussion_r4988878803
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219164925.cRgxcKel_zGYC-rikBJl8N6EJiMMm0MIWUMVVq7-KZ4@z>

> diff --git a/nixos/modules/programs/dux-edit.nix b/nixos/modules/programs/dux-edit.nix
> @@ -0,0 +1,33 @@
> [...]
> +    security.polkit = {
> +      enable = lib.mkDefault true;
> +      enablePkexecWrapper = lib.mkDefault true;
> +    };
> +  };
> +
> +  meta.teams = [ lib.teams.duxlabs ];
> +}

Okay, I understand now. The sole purpose of your program module is to enable two options belonging to a different program module—is that right? You don’t need a separate module for that; you can simply include those settings directly in your configuration. Now that I grasp what you’re doing, I’m firmly against it. You’re obscuring configuration options, which could compromise the security of less experienced users. A `programs.<name>` module is intended to provide additional configuration options for a specific program—for instance, allowing you to customize your editor so that it appears in magenta instead of blue. You want to extend your program with options so that you can configure it entirely within NixOS, avoiding the need for separate configuration files, in specific locations and/or languages, you don't know. However, what you’re doing here isn’t what this type of module is meant for. You're currently only hacking the options system of `NIXOS`. Could you please remove the security-sensitive options from your module and replace them with options that actually pertain to the program itself?
