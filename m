From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loads qt plugin paths as registered...
Date: Sat, 28 Jul 2018 01:34:52 +0000
Message-ID: <44047.c408573615@nixpkgs.nixlore.dev>
In-Reply-To: <44047@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047#issuecomment-408573615
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success!

![image](https://user-images.githubusercontent.com/132835/43351732-60547278-91e4-11e8-88df-681628b97239.png)
In this screenshot, we see how the search paths go from a 5.11.1 folder, go up a couple, go down a couple searching for 5.11.0.

~~I have to, first, do archaeological searches through the git log to see if there is any reason not to set the minor version in `qtCompatVersion`, but the comment says: ["3. Update `qtCompatVersion` below if the **minor** version number changes."](https://github.com/NixOS/nixpkgs/blob/53bf234c85b7e386d939ac5913366e9e97c8c47d/pkgs/development/libraries/qt-5/5.11/default.nix#L12).~~ (EDIT: Realised that in X.Y.Z Y is minor).  Though it looks promising; adding the patch version there makes it so *no environment manipulation is needed at all*.

@ttuegel any particular reason for using the major.minor only? Qt seems to dislike mis-matched libraries, at least going from higher to lower patch releases.

* * *

For the record, [here's the VM I'm using for testing](https://github.com/samueldr/_kde-system), with glorious hardcoded paths in the build.sh script.
