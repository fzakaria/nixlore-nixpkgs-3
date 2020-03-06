From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jellyfin-mpv-shim: init at 1.4.1
Date: Fri, 06 Mar 2020 07:22:00 +0000
Message-ID: <81817.rc388746408@nixpkgs.nixlore.dev>
In-Reply-To: <81817.rc388625340@nixpkgs.nixlore.dev>
References: <81817@nixpkgs.nixlore.dev> <81817.rc388625340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81817#discussion_r388746408
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/jellyfin-mpv-shim/default.nix b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  # error: [Errno 13] Permission denied: '/homeless-shelter'
> +  checkPhase = ''
> +    export HOME=$TMPDIR
> +  '';
> +
> +  propagatedBuildInputs = [ mpv python-mpv-jsonipc jellyfin-apiclient-python ];

Added and reordered the buildInputs.

I based this one on the plex-mpv-shim (#77884) which is also missing the GUI functionality:
```
[ WARNING] Cannot load GUI. Falling back to command line interface.
Traceback (most recent call last):
  File "/nix/store/faddcn3zaqj0q6zcanf6h6lglbp97dhm-plex-mpv-shim-1.7.12/lib/python3.7/site-packages/plex_mpv_shim/mpv_shim.py", line 39, in main
    from .gui_mgr import userInterface
  File "/nix/store/faddcn3zaqj0q6zcanf6h6lglbp97dhm-plex-mpv-shim-1.7.12/lib/python3.7/site-packages/plex_mpv_shim/gui_mgr.py", line 1, in <module>
    from pystray import Icon, MenuItem, Menu
ModuleNotFoundError: No module named 'pystray'
```
I will try to package the missing dependencies to enable the GUI.
