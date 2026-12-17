From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/wezterm: init
Date: Thu, 17 Dec 2026 23:15:22 +0000
Message-ID: <599780.rc4970585292@nixpkgs.nixlore.dev>
In-Reply-To: <599780.rc4970153720@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev> <599780.rc4970153720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780#discussion_r4970585292
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217231522.RHEUuO9LnegKQMOW-oRv_31BpHzK0IfcQklVi_YJqMg@z>

> diff --git a/nixos/tests/wezterm.nix b/nixos/tests/wezterm.nix
> @@ -0,0 +1,51 @@
> [...]
> +    assert '["saturation"] = 1' in config
> +    assert 'wezterm.on("gui-startup", function(cmd)' in config
> +    assert "window:gui_window():perform_action(wezterm.action.ToggleFullScreen, pane)" in config
> +    assert config.rstrip().endswith("return config")
> +
> +    # Verify wezterm is installed.
> +    machine.succeed("command -v wezterm")
> +    machine.succeed("wezterm --version")

Yes? We've a package option in the module. Why exactly is this a problem? I'm confused, to be honest.
