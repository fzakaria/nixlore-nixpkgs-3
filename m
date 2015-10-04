From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] digikam: improvements
Date: Sun, 04 Oct 2015 01:48:51 +0000
Message-ID: <10219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10219
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-  Now usable in non kde desktop environments.
  
  Build a immutable sycoca database and use
  wrappers to tie programs to this
  database and avoid interference from the
  outside by specifying a fixed `KDELIBS`
  and fixed/empty `XDG_DATA_DIRS`.
  
  Added missing dependencies to syscoca
  database so that the program is complete.
  
  Added all build time optional packages.
  
  Kipi-plugins now properly detected. Added
  almost all optional dependencies so that
  almost all plugins are usable.
  
  Now with vlc phonon backend for video playback.
  
  Now with ffmpeg thumbnailer for video items
  thumbnail creation.
  
  Now run without any error log.

Tests:
-  Ran most features of the standard program. Everything
  work perfectly without error logs.
-  Ran some of the kipi plugins. Work fine there too.
-  Ran face detection and fingerprint generation
  successfully.
-  Oxygen icons are now displayed properly.
-  Ran other wrapped executable successfully.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10219
base-commit: 0bf8a1a86df67649893726d50761567121330006
