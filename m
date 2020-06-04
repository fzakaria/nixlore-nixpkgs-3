From: "david-sawatzke" <david-sawatzke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mu editor
Date: Thu, 04 Jun 2020 23:53:08 +0000
Message-ID: <73975.c639178216@nixpkgs.nixlore.dev>
In-Reply-To: <73975@nixpkgs.nixlore.dev>
References: <73975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73975#issuecomment-639178216
X-GitHub-Login: david-sawatzke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've continued @das-g work at https://github.com/david-sawatzke/nixpkgs/tree/mu-editor-init, with some copy-pasta for pyqtchart, but it seems the python qscintilla package contains PyQt5?
```
pythonCatchConflictsPhase
Found duplicated packages in closure for dependency 'PyQt5':
  PyQt5 5.14.2 (/nix/store/viyh6yf9gjs4a55kyainh3d3vash3k0w-python3.7-PyQt5-5.14.2/lib/python3.7/site-packages)
  PyQt5 5.14.2 (/nix/store/bs29a9abcdkrk9damk8dac9zniagvljh-python3.7-qscintilla-2.11.2/lib/python3.7/site-packages)
```
If that's fixed mu *may* even work, but I wouldn't count on it and it needs some cleanup work.
@lsix Is there a reason python3Packages.qscintilla-qt5 include PyQt5? 

It seems the PyQt5 tree is mirrored with `lndir` for qscintilla-qt5
