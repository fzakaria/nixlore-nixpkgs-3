From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-studio: macOS TCC permissions (screen capture, audio, etc.) silently denied without prompt
Date: Thu, 24 Dec 2026 11:41:01 +0000
Message-ID: <606815.c8031673536@nixpkgs.nixlore.dev>
In-Reply-To: <606815@nixpkgs.nixlore.dev>
References: <606815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606815#issuecomment-8031673536
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to reproduce the missing popup on macOS 27.2, every single time I launch OBS it displays a popup. The package currently will need the permissions allowed on each update, but it should display the popup on first launch.

Please try this: `System Settings > Privacy & Security > Screen & System Audio Recording` then remove any OBS entries with the `−` button (switching them off and on is not enough) and on OBS, open `OBS > Review App Permissions...` and allow each item. Then quit OBS and open it again.

After this it should work as expected, this has to be repeated after each update.
