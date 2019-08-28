From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evtest-qt: use qt5's mkDerivation
Date: Wed, 28 Aug 2019 10:26:05 +0000
Message-ID: <67614.c525682824@nixpkgs.nixlore.dev>
In-Reply-To: <67614@nixpkgs.nixlore.dev>
References: <67614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67614#issuecomment-525682824
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg @ttuegel  as you both seem to know what's going on with qt apps.

Do either of you know why I can't get this to run with sudo? I get the following error,
```
sudo result/bin/evtest-qt                   ~/nixpkgs-review
No protocol specified
qt.qpa.xcb: could not connect to display :0
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, minimal, offscreen, vnc, xcb.

[1]    23611 abort      sudo result/bin/evtest-qt
```

Adding wrapQtAppsHook does not seem to work. The program works fine when not ran through root
