From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Digikam has no export plugins available
Date: Fri, 26 Oct 2018 04:52:57 +0000
Message-ID: <25424.c433285827@nixpkgs.nixlore.dev>
In-Reply-To: <25424@nixpkgs.nixlore.dev>
References: <25424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25424#issuecomment-433285827
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so I can reproduce that the “Export” menu doing nothing and the “Export” on tags answering “No export plugin available”, but this happens regardless of whether I run it via `XDG_DATA_DIRS="$(nix-build '<nixpkgs>' -A pkgs.libsForQt5.libkipi)/share:$XDG_DATA_DIRS" digikam` or just `digikam`, so the workaround appears not to work.

Now, this reproduction is on a 18.03 system. On same 18.03 system but pulling `digikam` from `nixos-unstable`, I get the following error log:
```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted
```
So there's most likely some impurity and definitively a problem in the packaging.

I'm currently on relatively stock XFCE, can also test on 18.09 with i3wm if anyone has an idea of a solution.

cc @the-kenny
