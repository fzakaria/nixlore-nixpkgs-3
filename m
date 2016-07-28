From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] KDE - systemsettings fails to show "Workspace theme" due to missing QTQuickControls dependency
Date: Thu, 28 Jul 2016 16:22:03 +0000
Message-ID: <17235.c235947193@nixpkgs.nixlore.dev>
In-Reply-To: <17235@nixpkgs.nixlore.dev>
References: <17235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17235#issuecomment-235947193
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We also need to patch kde-cli-tools in the same way.

I really want to avoid picking up one-off patches for every package because of this, which I mentioned before:

> Soon all the wrappers will be applied at the desktop level, which will fix the kcmshell5 issue.

EDIT: --- hard blockquote break to satisfy GitHub ---

> I noticed that the bluetooth applet is also complaining about missing qml, which can be fixed by adding kde5.bluez-qt to environment.systemPackages similarly to what @solson's suggested as a fix for qtquickcontrols.

`bluez-qt` is automatically installed if your system has Bluetooth enabled. Otherwise, there's no sense installing it because it won't work anyway. If the bluetooth Plasmoid has a problem, then it should be removed to its own package which is also conditional on having Bluetooth.
