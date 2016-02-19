From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildEnv silently ignore the mime files of packages
Date: Fri, 19 Feb 2016 20:03:21 +0000
Message-ID: <13134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13134
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Thunar file manager doesn't recognize the type of any file be default. All files are treated as having the `text/plain` mime type. [LinuxQuestions suggests to install shared-mime-info](http://www.linuxquestions.org/questions/linux-from-scratch-13/all-file-types-shown-with-same-icon-in-thunar-4175452990/) in order to solve this. This does work when the package is installed into the user profile, but it _doesn't_ work when it's installed as a system package for some reason (even if Thunar is a system package). Also, shouldn't the derivation make this work without any extra work?

Similar issues seem to be #12280 and #9678. Not sure if they might need similar fixes to what we conclude here.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13134
