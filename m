From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/wezterm: init
Date: Thu, 17 Dec 2026 23:13:42 +0000
Message-ID: <599780.rc4970570415@nixpkgs.nixlore.dev>
In-Reply-To: <599780.rc4970152712@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev> <599780.rc4970152712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780#discussion_r4970570415
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217231342.mp7bIJ-pt0THsT0jp67zqRj-N3NPNU__Ez8OL9VJ1HE@z>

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

Yeah. I sometimes have hard times to know, what nix does. Tests let me sleept better.
