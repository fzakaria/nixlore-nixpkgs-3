From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcc: init at 5.5.1
Date: Wed, 28 Aug 2019 17:34:56 +0000
Message-ID: <67617.rc318706227@nixpkgs.nixlore.dev>
In-Reply-To: <67617.patch.b047ec51734c@nixpkgs.nixlore.dev>
References: <67617@nixpkgs.nixlore.dev> <67617.patch.b047ec51734c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67617#discussion_r318706227
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/kcc/default.nix b/pkgs/applications/graphics/kcc/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, buildPythonApplication, fetchPypi, pythonAtLeast, pillow, pyqt5, psutil
> +, python-slugify, raven, p7zip, p7zipSupport ? true

you need to wrap it in a wrapQtAppsHook
```suggestion
, python-slugify, raven, p7zip, p7zipSupport ? true, wrapQtAppsHook
```

current behavior:
```
./results/kcc/bin/kcc
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted
```
