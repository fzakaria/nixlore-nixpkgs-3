From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-offline: 1.8.1 -> 1.8.2
Date: Sun, 16 Feb 2020 22:07:00 +0000
Message-ID: <79796.c586759742@nixpkgs.nixlore.dev>
In-Reply-To: <79796@nixpkgs.nixlore.dev>
References: <79796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79796#issuecomment-586759742
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is broken. With this change (i.e. commit ef809f0), `nix-build -A apt-offline .` then `result/bin/apt-offline` gives:

    Traceback (most recent call last):
      File "/nix/store/m2ayxr35nqbg11rr1v5wgjz96n9qbzka-apt-offline-1.8.2/bin/.apt-offline-wrapped", line 26, in <module>
        from apt_offline_core.AptOfflineCoreLib import main
      File "/nix/store/m2ayxr35nqbg11rr1v5wgjz96n9qbzka-apt-offline-1.8.2/lib/python3.7/site-packages/apt_offline_core/AptOfflineCoreLib.py", line 45, in <module>
        import apt
    ModuleNotFoundError: No module named 'apt'

On master (commit 56c4800), I don't get that error: I just see ordinary help text output:

    usage: apt-offline [-h] [--verbose] [--simulate] [-v] {set,get,install} ...

    Offline APT Package Manager - 1.8.1

    positional arguments:
      {set,get,install}

    optional arguments:
      -h, --help         show this help message and exit
      --verbose          Enable verbose messages
      --simulate         Just simulate. Very helpful when debugging
      -v, --version      show program's version number and exit

    (C) 2005 - 2017 Ritesh Raj Sarraf - This program comes with ABSOLUTELY NO WARRANTY. This is free software, and you are welcome to redistribute it under
    the GNU GPL Version 3 (or later) License
