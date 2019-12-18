From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pulseaudio equalizer "qpaeq" has missing run-time dependencies
Date: Wed, 18 Dec 2019 19:41:23 +0000
Message-ID: <8384.c567181335@nixpkgs.nixlore.dev>
In-Reply-To: <8384@nixpkgs.nixlore.dev>
References: <8384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8384#issuecomment-567181335
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far I've got it working with this:
```
#!/bin/bash

cp $(which qpaeq) qp
sed 's|dbus.mainloop.pyqt5|dbus.mainloop.glib|g' -i qp
sed 's|DBusQtMainLoop|DBusGMainLoop|g' -i qp
nix-shell -p python38Full python38Packages.pyqt5 python38Packages.dbus-python python38Packages.sip --command ./qp
```

This crashes with the error

```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```

Likely needs to be built as qt package

Since this would by default add qt5 as a dependency, I guess it would make sense to move qpaeq to it's own derivation and remove the binary from the default pulseaudio derivation?
