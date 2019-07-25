From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rednotebook: 2.8 -> 2.11.1
Date: Thu, 25 Jul 2019 23:51:39 +0000
Message-ID: <64189.c515255578@nixpkgs.nixlore.dev>
In-Reply-To: <64189@nixpkgs.nixlore.dev>
References: <64189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64189#issuecomment-515255578
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The import journal error is expected as it comes from this:
```python
try:
    # Load module from same directory
    import journal
    print('Starting RedNotebook from the source directory')
    journal.main()
except ImportError:
    # Load installed module
    import rednotebook.journal
    rednotebook.journal.main()
```
The actual error (also present in the current version 2.8) is:
```
Traceback (most recent call last):
  File "rednotebook-2.8/bin/.rednotebook-wrapped", line 12, in <module>
    import rednotebook.journal
  File "rednotebook-2.8/lib/python3.7/site-packages/rednotebook/journal.py", line 43, in <module>
    gi.require_version("Gtk", "3.0")
  File "python3.7-pygobject-3.32.1/lib/python3.7/site-packages/gi/__init__.py", line 129, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
```
It happens because Gtk was not added to `GI_TYPELIB_PATH`. gobject-introspection did not add it because it only looks at the packages at the [hostOffset](https://github.com/NixOS/nixpkgs/blob/19.03/pkgs/development/libraries/gobject-introspection/setup-hook.sh#L13). (It had looked at gtk3 before, but cross-compilation support must have been improved.) I have fixed this by moving gobject-introspection  from `nativeBuildInputs` to `buildInputs` in the additional commit to this PR: https://github.com/NixOS/nixpkgs/pull/64189/commits/066c08b764415c264fb6e94b190116384035bb7f .
