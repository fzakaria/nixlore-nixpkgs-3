From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/wezterm: init
Date: Thu, 17 Dec 2026 22:34:48 +0000
Message-ID: <599780.rc4970188365@nixpkgs.nixlore.dev>
In-Reply-To: <599780.patch.04e1d7216098@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev> <599780.patch.04e1d7216098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780#discussion_r4970188365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217223448.3W28LkAbZikSZlLeFZFF27c8IsKi19yXt7q7AWwusCQ@z>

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

```suggestion
```
I am not interested in maintaining such opinionated code snippets.
