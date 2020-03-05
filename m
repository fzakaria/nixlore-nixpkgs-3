From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jellyfin-mpv-shim: init at 1.4.1
Date: Thu, 05 Mar 2020 23:28:54 +0000
Message-ID: <81817.rc388625340@nixpkgs.nixlore.dev>
In-Reply-To: <81817.patch.cd39e297eadf@nixpkgs.nixlore.dev>
References: <81817@nixpkgs.nixlore.dev> <81817.patch.cd39e297eadf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81817#discussion_r388625340
X-GitHub-Login: jonringer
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

please use 1 entry per line and order alphabetically. Also add pillow and tkinter, which are needed by executable
```suggestion
  propagatedBuildInputs = [
    jellyfin-apiclient-python
    mpv
    pillow
    python-mpv-jsonipc
    tkinter
  ];
```

still might not work right:
```
Traceback (most recent call last):
  File "/nix/store/fara2bdicvvi0p8bmrgcz6s8d6yicijc-python3-3.7.6/lib/python3.7/multiprocessing/process.py", line 297, in _bootstrap
    self.run()
  File "/nix/store/p4jgrxxkkx7n5q92m32fpgc24p602r9k-jellyfin-mpv-shim-1.4.1/lib/python3.7/site-packages/jellyfin_mpv_shim/gui_mgr.py", line 380, in run
    from pystray import Icon, MenuItem, Menu
ModuleNotFoundError: No module named 'pystray'
```
