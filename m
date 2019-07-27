From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.6.3 -> 1.7.0
Date: Sat, 27 Jul 2019 01:57:52 +0000
Message-ID: <65150.c515642704@nixpkgs.nixlore.dev>
In-Reply-To: <65150@nixpkgs.nixlore.dev>
References: <65150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65150#issuecomment-515642704
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `wrapQtAppsHook` only address plugins, such as xcb, not loading. It does not address the missing `PyQt5.QtQml` module. According to a working build of `qutebrowser`, that module is actually missing from PyQt5. This can be seen by comparing the `PyQt5` referenced by working and non-working builds of `qutebrowser`. In the working build you'll see the files `QtQml.pyi` and `QtQml.so` in `/nix/store/*PyQt*/lib/python*/site-packages/PyQt5/. In the non-working build those two files will not be present. In fact, I recall seeing other missing files, such as QtWebEngine.
