From: "shuhaowu" <shuhaowu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Sat, 11 Apr 2020 21:20:15 +0000
Message-ID: <65399.c612515829@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-612515829
X-GitHub-Login: shuhaowu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this wrap with the python development mode is broken. See this demo repository I created: https://github.com/shuhaowu/nix-qt-python-dev-mode-failure. 


To reproduce:

1. Clone that repository.
2. `$ nix-shell`
3. `$ qt-test`
4. Watch the following error occur and the program crashes:
```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```

However, outside of nix-shell is fine. To reproduce:

1. Clone that repository.
2. `$ nix-build`
3. `$ result/bin/qt-test`
4. See the hello world message.

What's going on here? Also any criticism on my default.nix file is welcome as I'm still a nix noob.
