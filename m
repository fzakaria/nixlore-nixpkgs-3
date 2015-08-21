From: "michelk" <michelk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdal: python bindings fail on non-NixOS systems
Date: Fri, 21 Aug 2015 13:05:59 +0000
Message-ID: <9386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9386
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On linux with `nixpkgs`, gdal-python-scripts fail. Eg.
```
gdal_merge.py -h
     Traceback (most recent call last):
      File "/home/michelk/.nix-profile/bin/gdal_merge.py", line 37, in <module>
        import gdal
    ImportError: No module named gdal
```
I have the suspicion, that the python-library-path is set to the system's path (`/usr/lib/python2.7/`).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9386
