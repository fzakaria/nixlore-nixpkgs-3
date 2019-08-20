From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'gi.repository.Gst' object has no attribute '_overrides_module'
Date: Tue, 20 Aug 2019 16:31:31 +0000
Message-ID: <41711.c523093120@nixpkgs.nixlore.dev>
In-Reply-To: <41711@nixpkgs.nixlore.dev>
References: <41711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41711#issuecomment-523093120
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this on 1412af4b.

```python
#!/usr/bin/env nix-shell
#!nix-shell -p "python3.withPackages (pp: [pp.gst-python pp.pygobject3])" -p gobject-introspection -p gst_all_1.gstreamer -p gst_all_1.gst-plugins-base -i python3

import gi
gi.require_version("Gst", "1.0")
from gi.repository import Gst

try:
    getattr(Gst, "_overrides_module")
except AttributeError:
    print("Python gst overrides not installed! Try 'apt install python-gst-1.0' or 'apt install python3-gst-1.0'")

print(Gst.Fraction(15, 1))
```

prints

```
/nix/store/vvbwb8xmqr8mic0vlayx667wb1zmlzzw-python3-3.7.4-env/lib/python3.7/site-packages/gi/module.py:82: Warning: g_type_get_qdata: assertion 'node != NULL' failed
  if gtype and gtype.pytype:
/nix/store/vvbwb8xmqr8mic0vlayx667wb1zmlzzw-python3-3.7.4-env/lib/python3.7/site-packages/gi/module.py:205: Warning: g_type_get_qdata: assertion 'node != NULL' failed
  type_ = g_type.pytype
/nix/store/vvbwb8xmqr8mic0vlayx667wb1zmlzzw-python3-3.7.4-env/lib/python3.7/site-packages/gi/module.py:219: Warning: g_type_get_qdata: assertion 'node != NULL' failed
  g_type.pytype = wrapper
/nix/store/vvbwb8xmqr8mic0vlayx667wb1zmlzzw-python3-3.7.4-env/lib/python3.7/site-packages/gi/module.py:219: Warning: g_type_set_qdata: assertion 'node != NULL' failed
  g_type.pytype = wrapper
/nix/store/vvbwb8xmqr8mic0vlayx667wb1zmlzzw-python3-3.7.4-env/lib/python3.7/site-packages/gi/overrides/__init__.py:197: Warning: g_type_get_qdata: assertion 'node != NULL' failed
  g_type.pytype = type_
/nix/store/vvbwb8xmqr8mic0vlayx667wb1zmlzzw-python3-3.7.4-env/lib/python3.7/site-packages/gi/overrides/__init__.py:197: Warning: g_type_set_qdata: assertion 'node != NULL' failed
  g_type.pytype = type_
/nix/store/2zqdjd1xrg4nljkkxi9mw6bgy132rz1x-python3-3.7.4/lib/python3.7/importlib/_bootstrap.py:219: Warning: g_type_set_qdata: assertion 'node != NULL' failed
  return f(*args, **kwds)
15/1

```
