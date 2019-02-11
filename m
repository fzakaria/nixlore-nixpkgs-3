From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocs: init at 18.12.0
Date: Mon, 11 Feb 2019 23:45:55 +0000
Message-ID: <55584.r202404628@nixpkgs.nixlore.dev>
In-Reply-To: <55584@nixpkgs.nixlore.dev>
References: <55584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55584#pullrequestreview-202404628
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The startup of `rocs` breaks in my rather minimalistic environment (without KDE) with the following error:

```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

[1]    10176 abort      ./result/bin/rocs
```

A common workaround for this is to wrap `QT_PLUGIN_PATH` in a `postInstall` hook using `wrapProgram`. The full issue is described in #44047.
