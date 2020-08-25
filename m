From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qtile missing optional python modules
Date: Tue, 25 Aug 2020 17:59:56 +0000
Message-ID: <45039.c680181861@nixpkgs.nixlore.dev>
In-Reply-To: <45039@nixpkgs.nixlore.dev>
References: <45039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45039#issuecomment-680181861
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running my config on 19aac2413ae2810a47850f165a592cbe0d06f744 requires me to add _psutil_ to the `pythonPath`. Also as a an update to the OP here's a list of python packages that I could identify:

```nix
  qtile = self.nixpkgs-master.qtile.overrideAttrs(oldAttrs: {
    pythonPath = oldAttrs.pythonPath ++ (with self.python37Packages; [
      psutil
      dbus-python
      pyxdg
      mpd2
      # python-wifi
      # iwlib
      dateutil
      keyring
    ]);
  });
```

I couldn't identify the ones which are commented, however my config doesn't seem to rely on them anyway.
