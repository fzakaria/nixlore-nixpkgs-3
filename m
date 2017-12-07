From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Thu, 07 Dec 2017 17:13:42 +0000
Message-ID: <24986.c350033882@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-350033882
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect the `AttributeError (module 'pypredict' has no attribute 'lm') ... ERROR` is caused by tests not being wrapped. I tried various combinations of env vars, including the following but nothing really seems to help.

```nix
  checkPhase = ''
    export PYTHONPATH="$out/lib/${python3.libPrefix}/site-packages:$PYTHONPATH"
    export PYDIR=$out/lib/${python3.libPrefix}/site-packages
    export XDG_DATA_DIRS="$out/share:$XDG_DATA_DIRS"
    export GIO_EXTRA_MODULES="$out/lib/gio/modules:$GIO_EXTRA_MODULES"
    dbus-run-session \
      --config-file=${dbus.daemon}/share/dbus-1/session.conf \
      sh -c " \
        ${gnome3.dconf.lib}/libexec/dconf-service & \
        python setup.py test
      "
  '';
```

Maybe some Nix Python people might help too.
