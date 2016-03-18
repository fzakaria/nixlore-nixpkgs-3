From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catfish: init at 1.4.1
Date: Fri, 18 Mar 2016 23:01:59 +0000
Message-ID: <14001.c198572602@nixpkgs.nixlore.dev>
In-Reply-To: <14001@nixpkgs.nixlore.dev>
References: <14001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14001#issuecomment-198572602
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like there are missing build inputs, resulting in import errors during the test phase:

```
/tmp/nix-build-catfish-1.4.1.drv-0/catfish-1.4.1/catfish_lib/helpers.py:23: PyGIWarning: Gtk was imported without specifying a version first. Use gi.require_version('Gtk', '3.0') before import to ensure that the right version gets loaded.
  from gi.repository import Gtk, GObject
ERROR: Python module zeitgeist.client not found
ERROR: Python module zeitgeist.datamodel not found
ERROR: Python module zeitgeist not found
```

Also, there are some errors related to SQLAlchemy; no idea if that's related to this change or not.
