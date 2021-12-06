From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chrome-gnome-shell: Fix missing introspection data
Date: Mon, 06 Dec 2021 19:08:51 +0000
Message-ID: <87744.c987087939@nixpkgs.nixlore.dev>
In-Reply-To: <87744@nixpkgs.nixlore.dev>
References: <87744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87744#issuecomment-987087939
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this issue still - chrome-gnome-shell is still v10.1 and I'm seeing this error in the Chrome terminal output:
```
Mon Dec 06 19:57:51 😢  ERR 127 wmertens-nixos ~/Projects/Cap on master*
3078 $ /nix/store/05sszdlgbmx7xc0j5wl8b7ycp1496ipc-python3.9-pygobject-3.42.0/lib/python3.9/site-packages/gi/types.py:217: Warning: g_param_spec_pool_lookup: assertion 'pool != NULL' failed
  _gi.type_register(cls, namespace.get('__gtype_name__'))
/nix/store/05sszdlgbmx7xc0j5wl8b7ycp1496ipc-python3.9-pygobject-3.42.0/lib/python3.9/site-packages/gi/types.py:217: Warning: g_param_spec_pool_insert: assertion 'pool != NULL' failed
  _gi.type_register(cls, namespace.get('__gtype_name__'))
Traceback (most recent call last):
  File "/nix/store/i8qn9l78z22p55c753mfwsli7yl8l47j-chrome-gnome-shell-10.1/bin/.chrome-gnome-shell-wrapped", line 585, in <module>
    app = ChromeGNOMEShell(run_as_service)
  File "/nix/store/i8qn9l78z22p55c753mfwsli7yl8l47j-chrome-gnome-shell-10.1/bin/.chrome-gnome-shell-wrapped", line 59, in __init__
    Gio.Application.__init__(
TypeError: gobject `__main__+ChromeGNOMEShell' doesn't support property `application_id'
```
