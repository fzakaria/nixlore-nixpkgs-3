From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: riot-desktop crashes when attempting to attach a file on KDE system
Date: Fri, 27 Mar 2020 23:30:41 +0000
Message-ID: <83544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83544
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The riot-desktop package crashes on NixOS systems where KDE is the only explicitly installed
desktop environment.

**To Reproduce**
Steps to reproduce the behavior:
1. Install KDE and riot-desktop
2. launch riot-desktop, sign in and join a room
3. click the paperclip to attach a file

**Expected behavior**
The KDE file chooser should pop up allowing you to select a file

**Additional context**
My best guess based on the terminal output is that Matrix is trying to use some kind of GTK library to determine the file chooser and does not list it as a dependency.

Terminal output of the crashing program:
> Seshat isn't installed, event indexing is disabled.
> xdg-mime: application argument missing
> Try 'xdg-mime --help' for more information.
> Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
> No update_base_url is defined: auto update is disabled
> (node:20600) ProtocolDeprecateCallback: The callback argument of protocol module APIs is no
> longer needed.
> (node:20600) ProtocolDeprecateCallback: The callback argument of protocol module APIs is no
> longer needed.
> [20661:0327/182117.679930:ERROR:buffer_manager.cc(488)] [.DisplayCompositor]GL ERROR
> :GL_INVALID_OPERATION : glBufferData: <- error from previous GL command

> (electron:20600): GLib-GIO-ERROR **: 18:21:28.629: No GSettings schemas are installed on the
> system
> [1]    20600 trace trap (core dumped)  riot-desktop

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83544
