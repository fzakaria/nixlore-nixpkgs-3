From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ffmpeg: refactor, ffmpeg -> ffmpeg-full & add ffmpeg (minimal)
Date: Fri, 03 Apr 2015 22:24:13 +0000
Message-ID: <7160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7160
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this PR the default ffmpeg build now only includes dependencies required by builds that link against or use ffmpeg.  The current feature-complete build is moved to `ffmpeg-full` and backwards compatibility has been removed.  `ffmpeg-full` will use the latest version of ffmpeg available which allows the versioning to be removed from the build simplifying things.  The default ffmpeg build is now simpler and easier to maintain, and still supports all versions of ffmpeg.

I did not add network support or x11 screen grabbing support because I couldn't find any builds that use it, if anyone knows of any please let me know and I will re-add it.  Most link directly against libX11, etc... instead of using ffmpeg.

@edolstra 
This PR should resolve 3779aa0 in a clean way and help with #7117.

The mixed hyphen and camel case has been removed, it was caused because I copied optionals directly from the configure script and appended a suffix.  The `faacSupport` vs `faacExtlib` suffix is because all optionals are seperated into categories, Extlib, Programs, Library, Licensing, Documentation, Build & Developer, however only the external libraries that are disabled by default use this.

@peti 
I migrated it to use `stdenv.lib.enableFeature`, I wasn't aware a builtin function existed.

@vcunat 
I also added the `inherit (stdenv) isLinux` etc... changes you mentioned

@spwhitt @henrytill
I changed the way the darwin fixes were implemented a bit for `ffmpeg` & `ffmpeg-full` so if the changes break anything on Darwin let me know.

@copumpkin @Fuuzetsu

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7160
base-commit: 066d6146fc4d84848095b2633d4a82330c271121
