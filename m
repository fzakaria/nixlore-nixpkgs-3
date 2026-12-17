From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wezterm: init
Date: Thu, 17 Dec 2026 22:31:34 +0000
Message-ID: <599780.rc4970153720@nixpkgs.nixlore.dev>
In-Reply-To: <599780.patch.b70b3a601de1@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev> <599780.patch.b70b3a601de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780#discussion_r4970153720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217223134.EHgk_FL1UHYZH7Ed--cE5HNf_NfpjiyFdhgELbKyO2I@z>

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

And this is a package test
