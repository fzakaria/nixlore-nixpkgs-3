From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] KDE - systemsettings fails to show "Workspace theme" due to missing QTQuickControls dependency
Date: Thu, 28 Jul 2016 16:18:00 +0000
Message-ID: <17235.c235945979@nixpkgs.nixlore.dev>
In-Reply-To: <17235@nixpkgs.nixlore.dev>
References: <17235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17235#issuecomment-235945979
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also need to patch `kde-cli-tools` in the same way.

I noticed that the bluetooth applet is also complaining about missing qml, which can be fixed by adding `kde5.bluez-qt` to environment.systemPackages similarly to what @solson's suggested as a fix for qtquickcontrols.
