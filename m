From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texmacs: 1.99.11 -> 1.99.13
Date: Tue, 13 Oct 2020 16:24:15 +0000
Message-ID: <84816.c707857964@nixpkgs.nixlore.dev>
In-Reply-To: <84816@nixpkgs.nixlore.dev>
References: <84816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84816#issuecomment-707857964
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But it won't launch:

```
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)

```

You should use `mkDerivation` instead of `stdenv.mkDerivation` as `libsForQt5.callPackage` will wrap it properly. Additionally, to make the resulting executable not being double wrapped, you should replace `wrapProgram` with an appropriate addition to `makeWrapperArgs`.
