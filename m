From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qscintilla: revert bump to fix the build
Date: Wed, 02 May 2018 16:46:12 +0000
Message-ID: <39860.c386043897@nixpkgs.nixlore.dev>
In-Reply-To: <39860@nixpkgs.nixlore.dev>
References: <39860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39860#issuecomment-386043897
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(short side note, I'm currently running `nox-review` to reduce the risk of breakage, but that may take some time)

> Added issue to blacklist this for nixpkgs-update

This is definetely an appropriate measure to do for now I guess, however I think that the *core* issue behind the breakage we experience is a different one:

several packages in `nixpkgs` live in the "main" set (e.g. `nixos.foo`), but have specialized derivations in meta pages (e.g. `nixos.metapackage.foo`).

One example is `qscintilla` where the `qt5` derivation lives in `nixos.libsForQt5.qscintilla`, but the `qt4` derivation (which was obviously not tested) lives in `nixos.qscintilla`. Another specimen would be `dlib` with `nixos.dlib` and `nixos.pythonPackages.dlib` which use the same source. Unfortunately I don't know too much about how `nixpkgs-update` works ATM, but I guess that we'll have to enhance the testing logic a bit as this is definetely an avoidable issue :-)
