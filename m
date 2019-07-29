From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: This application failed to start because no Qt platform plugin could be initialized.
Date: Mon, 29 Jul 2019 13:53:14 +0000
Message-ID: <64984.c516000892@nixpkgs.nixlore.dev>
In-Reply-To: <64984@nixpkgs.nixlore.dev>
References: <64984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64984#issuecomment-516000892
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dug into this further yesterday, and though I don't have a solution, the problem points to three things:

1. The `qutebrowser` package needs to be modified to use `wrapQtAppsHook`. That part is easy, and I already have a commit for it.
2. `PyQt5` is building in such a way that not all of its modules are included, namely the QtQml module. This results in another runtime error; visible after `wrapQtAppsHook` has been applied.
3. The reason `PyQt5` is building with missing modules is because during the build process it uses `qtbase` tooling to determine whether said modules should be built. In the past, the tooling would return in the affirmative, causing the module to be build. However, as of late the tooling returns in the negative, thus the modules don't get built. This can be seen in the trunk/master python37Packages.pyqt5 builds on Hydra; just search for QtQml.

It is number 3 above where I'm stuck. It seems like it's due to a change in `qtbase`, but I don't know what that change could be, nor how to test for it.

**Note:** I ruled out the mismatch between PyQt 5.11 and Qt 5.22 as a potential cause by forcing PyQt 5.11 to build against Qt 5.11.
