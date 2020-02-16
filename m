From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mps-youtube: 0.2.8 -> unstable-2020-01-28
Date: Sun, 16 Feb 2020 17:28:41 +0000
Message-ID: <80269.r359417564@nixpkgs.nixlore.dev>
In-Reply-To: <80269@nixpkgs.nixlore.dev>
References: <80269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80269#pullrequestreview-359417564
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this commit is broken
```
$ ./results/python37Packages.mps-youtube/bin/mpsyt
could not load MPRIS interface. missing libraries.
Traceback (most recent call last):
  File "/nix/store/fiwc2apkmm7840d5vb2fmhh5lml2dhwy-python3.7-mps-youtube-unstable-2020-01-28/bin/.mpsyt-wrapped", line 6, in <module>
    from mps_youtube import main
  File "/nix/store/fiwc2apkmm7840d5vb2fmhh5lml2dhwy-python3.7-mps-youtube-unstable-2020-01-28/lib/python3.7/site-packages/mps_youtube/__init__.py", line 9, in <module>
    from . import main
  File "/nix/store/fiwc2apkmm7840d5vb2fmhh5lml2dhwy-python3.7-mps-youtube-unstable-2020-01-28/lib/python3.7/site-packages/mps_youtube/main.py", line 30, in <module>
    from . import g, c, commands, screen, history, util
  File "/nix/store/fiwc2apkmm7840d5vb2fmhh5lml2dhwy-python3.7-mps-youtube-unstable-2020-01-28/lib/python3.7/site-packages/mps_youtube/commands/__init__.py", line 5, in <module>
    from ..main import completer
ImportError: cannot import name 'completer' from 'mps_youtube.main' (/nix/store/fiwc2apkmm7840d5vb2fmhh5lml2dhwy-python3.7-mps-youtube-unstable-2020-01-28/lib/python3.7/site-packages/mps_youtube/main.py)

[nix-shell:/nix/store/fiwc2apkmm7840d5vb2fmhh5lml2dhwy-python3.7-mps-youtube-unstable-2020-01-28/lib/python3.7/site-packages]$ cd mps_youtube
__init__.py  c.py      commands   content.py       description_parser.py  helptext.py  init.py   main.py   paths.py   players      playlists.py  streams.py       util.py
__pycache__  cache.py  config.py  contentquery.py  g.py                   history.py   listview  mpris.py  player.py  playlist.py  screen.py     terminalsize.py
```
they reference a module that doesn't exist anymore
