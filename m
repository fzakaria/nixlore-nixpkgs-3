From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluedevil: make bluez-qt a propagatedBuildInputs
Date: Sat, 27 Jul 2019 15:24:56 +0000
Message-ID: <65440.c515692165@nixpkgs.nixlore.dev>
In-Reply-To: <65440@nixpkgs.nixlore.dev>
References: <65440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65440#issuecomment-515692165
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even with explicit install, `bluez` does not appear in `$QT_PLUGIN_PATH`.

Those aren't plugins, they are Plasmoids which are QML widgets. When installed to the system profile, I would expect them to appear in `/run/current-system/sw/lib/qt-5.12/qml`. Unfortunately, QML widgets usually need to be installed system-wide: we can't use a wrapper as with plugins because there isn't an executable to wrap.
