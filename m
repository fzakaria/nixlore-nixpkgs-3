From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] kmail: init at 17.04.0
Date: Fri, 12 May 2017 18:48:59 +0000
Message-ID: <20576.c301156497@nixpkgs.nixlore.dev>
In-Reply-To: <20576@nixpkgs.nixlore.dev>
References: <20576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20576#issuecomment-301156497
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Including `oxygen-icons5` with akondi does not solve the icon problem.

I've now tried to run kmail from @ttuegel's branch with stable nixos 17.03. That fails with this error:

```
$ kmail
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "/nix/store/ssk5scyy69zzzwlmbqvp74383vch01if-qtbase-5.8.0/lib/qt5/plugins".

Available platform plugins are: wayland-org.kde.kwin.qpa, minimal, offscreen, xcb, vnc.

Reinstalling the application may fix this problem.
Aborted
```

That's probably caused by the fact that @ttuegel's branch uses Qt 5.8.0 and NixOS 17.0.3 is on Qt 5.6.2.
