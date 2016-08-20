From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vala shouldn't have a default version
Date: Sat, 20 Aug 2016 15:00:55 +0000
Message-ID: <17869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17869
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

vala major versions break backwards compatibility. This, while using older vala version causes runtime errors and possibly compile time errors.

As such, vala shouldn't have a default version.

Note: Originally, this issue was about tracking the current version with the default vala namespace thinking the breakage only goes one way. Informed there's issues with runing both too old and too new versions, the proposal is now changed to dropping the vala default namespace altogether.

Original submission:
Beyond the obvious bug fixes, upstream vala updates (0.32.1 being the latest) include binding and symbol updates matching latest GTK\GNOME libraries: https://github.com/GNOME/vala/commits/0.32.1

In practice, this means that vala needs to track the latest packaged gtk and glib or runtime and compile time error will occur. Already, the latest GNOME explicitly depends on 0.32 vala branch.

However, while vala itself compiles quickly enough, the whole gnome ecosystem depends on vala and will need recompilation & testing for the newer bindings.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17869
