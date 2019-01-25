From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5: could not find the qt platform plugin "cocoa" in ""
Date: Fri, 25 Jan 2019 04:03:19 +0000
Message-ID: <42893.c457448269@nixpkgs.nixlore.dev>
In-Reply-To: <42893@nixpkgs.nixlore.dev>
References: <42893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42893#issuecomment-457448269
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, the fix for this is:

```
$ nix-env -iA nixpkgs.qt5.qtbase
$ export XDG_DATA_DIRS=$HOME/.nix-profile/share:$XDG_DATA_DIRS
```
