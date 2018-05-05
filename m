From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liferea: 1.12.2 -> 1.12.3
Date: Sat, 05 May 2018 19:22:03 +0000
Message-ID: <40008.c386828762@nixpkgs.nixlore.dev>
In-Reply-To: <40008@nixpkgs.nixlore.dev>
References: <40008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40008#issuecomment-386828762
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GNOME Keyring does not seem to work:
```
(liferea:17662): libpeas-WARNING **: 21:17:32.549: Error importing plugin 'gnome-keyring':
Traceback (most recent call last):
  File "/nix/store/m9yn46ynzj03qdw74s1v65kfw0brmidc-python3-3.6.5/lib/python3.6/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 994, in _gcd_import
  File "<frozen importlib._bootstrap>", line 971, in _find_and_load
  File "<frozen importlib._bootstrap>", line 955, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 665, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 678, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/y4r33whmzp5h48lf9zr5qy6sjkjdxj06-liferea-1.12.3/lib/liferea/plugins/gnome-keyring.py", line 26, in <module>
    gi.require_version('GnomeKeyring', '1.0')
  File "/nix/store/ciklk8cbki2wchyq5kb92rnw6j0ayy15-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/__init__.py", line 130, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace GnomeKeyring not available
```
But we are going to remove `libgnome-keyring`, perhaps we should wait for https://github.com/lwindolf/liferea/issues/436
