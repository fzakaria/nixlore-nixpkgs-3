From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kitty wrapper does not work on MacOS
Date: Fri, 10 May 2019 08:44:47 +0000
Message-ID: <61231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61231
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Due to MacOS oddities `kitty` does not work when executed as symlink(https://github.com/kovidgoyal/kitty/issues/1539) and hence, the wrapper installed via https://github.com/NixOS/nixpkgs/blob/48a65ef9e62142712ca7e91d472787554a32649b/pkgs/applications/misc/kitty/default.nix#L93
cannot work on MacOS.
In fact, `${pkgs.kitty}/bin/kitty` is unusable on MacOS whatever the content is.

Any idea what could be done about this?
Should we remove the `bin` directory altogether from the build output to prevent confusion?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61231
