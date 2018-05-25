From: "ariutta" <ariutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: "Segmentation fault: 11" on macOS
Date: Fri, 25 May 2018 22:44:06 +0000
Message-ID: <40956.c392206055@nixpkgs.nixlore.dev>
In-Reply-To: <40956@nixpkgs.nixlore.dev>
References: <40956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40956#issuecomment-392206055
X-GitHub-Login: ariutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also got the "Please ensure..." message when I tried starting Anki with with an option specifying my profile:

> DYLD_FRAMEWORK_PATH=/System/Library/Frameworks `nix-build '<nixpkgs>' -A anki --no-out-link`/bin/anki -p andersriutta

When I open Anki while holding down shift (skip automatic syncing and addon loading), I get an Import window, but I don't get the "Please ensure..." message.

Maybe related: inside the DMG from ankiweb, there are files like

* `Anki.app/Contents/Info.plist` (has variables like `PyRuntimeLocations` and `PythonExecutable`)
* `Anki.app/Contents/Resources/__boot__.py`
* `Anki.app/Contents/Resources/ankiqtmac.py `

Do we need to start Anki using those files instead of just running the command you specified?
