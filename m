From: "ento" <ento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: non-nixos: Could not initialize GLX, Aborted (core dumped)
Date: Mon, 25 Oct 2021 19:00:38 +0000
Message-ID: <82959.c951216959@nixpkgs.nixlore.dev>
In-Reply-To: <82959@nixpkgs.nixlore.dev>
References: <82959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82959#issuecomment-951216959
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While setting `QT_XCB_GL_INTEGRATION` to `none` allows the app to launch and host/join meetings, participants don't get rendered in the meeting view and I get black rectangles instead; I can't see others or myself but other participants can see me. A few other UI elements are also blank:

- Initial view where there are four buttons to the left and upcoming meetings are shown to the right: The area above the list of meetings (or the message "No upcoming meetings today") where the current time is shown with a background image is empty / white.
- Settings -> Video: Video preview is grayed out.
- Settings -> Virtual Background: List of background images just show blank spaces. Only the "None" choice is black and the rest are white.

I'm on Ubuntu and launching the app installed with the official .deb with `QT_XCB_GL_INTEGRATION=none /usr/bin/zoom`  results in the same state. Unsetting the environment variable makes it functional again.

Official .deb version: 5.8.0 (16)
nixpkgs: 21.11pre320922.ee084c02040
