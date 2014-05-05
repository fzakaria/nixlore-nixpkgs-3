From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow Git-annex to build, using fsnotify, on Darwin
Date: Mon, 05 May 2014 08:38:55 +0000
Message-ID: <2519.c42168413@nixpkgs.nixlore.dev>
In-Reply-To: <2519@nixpkgs.nixlore.dev>
References: <2519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2519#issuecomment-42168413
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about this: we don't set the `dbus` and `inotify` flags at all and instead trust that the compiler can figure out the proper values at configure time. That means we don't have to introduce a conditional into the git-annex expression.

Then we decide whether `dbus` should be a real store path or `null` in `pkgs/applications/version-management/git-and-tools/default.nix`, where the git-annex build function is called. The some goes for the choice of the notify backend: we chose the appropriate one when calling the expression, instead of having the expression expect several notify back-ends but use only one. We could call that argument `notifyBackend` instead of `hinotify` for clarity.
