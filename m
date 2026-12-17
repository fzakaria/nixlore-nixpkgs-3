From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/wezterm: init
Date: Thu, 17 Dec 2026 22:31:29 +0000
Message-ID: <599780.rc4970152712@nixpkgs.nixlore.dev>
In-Reply-To: <599780.patch.9defaa0cf9a1@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev> <599780.patch.9defaa0cf9a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780#discussion_r4970152712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217223129.cDe_m9jz8oBYCmKhCRoTKqI8Dmbow9oUatKVP9SBn8E@z>

> diff --git a/nixos/tests/wezterm.nix b/nixos/tests/wezterm.nix
> @@ -0,0 +1,51 @@
> [...]
> +    assert 'config["window_background_image"] = "/home/ulysses/Pictures/yogul.jpg"' in config
> +    assert 'config["window_background_image_hsb"] =' in config
> +    assert '["brightness"] = 0.1' in config
> +    assert '["hue"] = 1' in config
> +    assert '["saturation"] = 1' in config
> +    assert 'wezterm.on("gui-startup", function(cmd)' in config
> +    assert "window:gui_window():perform_action(wezterm.action.ToggleFullScreen, pane)" in config
> +    assert config.rstrip().endswith("return config")

This is just testing if the module system is working
