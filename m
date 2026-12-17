From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wezterm: init
Date: Thu, 17 Dec 2026 23:20:51 +0000
Message-ID: <599780.rc4970634002@nixpkgs.nixlore.dev>
In-Reply-To: <599780.rc4970188365@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev> <599780.rc4970188365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780#discussion_r4970634002
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217232051.dwEQW4St4s-yh8pW39qsqOFoulwOij_MvHQ39Qhz4UE@z>

> diff --git a/nixos/modules/programs/wezterm.nix b/nixos/modules/programs/wezterm.nix
> @@ -0,0 +1,135 @@
> [...]
> +
> +  mkFullScreen = ''
> +    wezterm.on("gui-startup", function(cmd)
> +      -- Spawn the initial window/tab/pane
> +      local tab, pane, window = wezterm.mux.spawn_window(cmd or {})
> +      window:gui_window():perform_action(wezterm.action.ToggleFullScreen, pane)
> +    end)
> +  '';

I thought I'm the maintainer in this case? I’d really love to have a full-screen option. I’m one of those people who likes to view their terminal in full screen.
