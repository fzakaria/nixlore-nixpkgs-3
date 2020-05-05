From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gspeech: init at 0.9.2
Date: Tue, 05 May 2020 16:28:09 +0000
Message-ID: <86641.c624158803@nixpkgs.nixlore.dev>
In-Reply-To: <86641@nixpkgs.nixlore.dev>
References: <86641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86641#issuecomment-624158803
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build locally (with sandboxing, on NixOS) fails with the following error:
```sh
$ git clone https://github.com/mothsART/nixpkgs
$ git checkout feature/new-package-gspeech
$ nix build -I nixpkgs=./ nixpkgs.gspeech
builder for '/nix/store/z90zqbzd3b7g5hapbc5956rv4bh5rrdg-gSpeech-0.9.0.drv' failed with exit code 1; last 10 log lines:
  writing entry points to gspeech.egg-info/entry_points.txt
  writing top-level names to gspeech.egg-info/top_level.txt
  package init file 'speech/workers/__init__.py' not found (or not a regular file)
  package init file 'speech/workers/fr_FR/__init__.py' not found (or not a regular file)
  reading manifest file 'gspeech.egg-info/SOURCES.txt'
  writing manifest file 'gspeech.egg-info/SOURCES.txt'
  running build_ext
  /build/source/speech/widgets/save.py:5: PyGIWarning: Gtk was imported without specifying a version first. Use gi.require_version('Gtk', '3.0') before import to ensure that the right version gets loaded.
    from gi.repository import Gtk
  error: [Errno 13] Permission denied: '/homeless-shelter'
[1 built (1 failed), 174 copied (803.4 MiB), 178.9 MiB DL]
error: build of '/nix/store/z90zqbzd3b7g5hapbc5956rv4bh5rrdg-gSpeech-0.9.0.drv' failed
```

I see ofborg has the exact same problem [trying to build gspeech](https://github.com/NixOS/nixpkgs/pull/86641/checks?check_run_id=646318879). Unfortunately, I'm not too familiar with building python packages in nix, so my helping is limited.

This error: `error: [Errno 13] Permission denied: '/homeless-shelter'` usually happens when a program tries to write to the `$HOME` directory during the build (`$HOME` is set to `/homeless-shelter` which does not exist, on purpose), which is forbidden.
