From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package `arcan` and `durden`
Date: Tue, 09 Jul 2019 23:36:48 +0000
Message-ID: <49626.c509848982@nixpkgs.nixlore.dev>
In-Reply-To: <49626@nixpkgs.nixlore.dev>
References: <49626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49626#issuecomment-509848982
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've succeeded in building and running Arcan and Durden.  [The package definition for Arcan](https://github.com/gazally/nixpkgs/commit/59acd48ded64b3042bf1782d3844fd58b1a1df78) works but I'm sure there are things in the closure that don't belong (X11?).  I started with Void Linux's dependency list and kept adding things cmake complained about until it built.

Getting it running was challenging because it depends on a bunch of environment variables being set correctly and neither the error messages or the documentation are all that clear.  It also wants its binary to be SUID.  Here's what I've been doing while working on the package and figuring out how to run the binary:

From a virtual terminal:
```
$ nix-build '<nixpkgs>' -A arcan -I nixpkgs=/path/to/my/branch
$ sudo cp result/bin/arcan .
$ sudo chmod +s arcan
$ ./arcan durden
```
Here are my settings for the environment variables:
```
export ARCAN_APPLBASEPATH=$HOME/.config/arcan/appl
export ARCAN_APPLSTOREPATH=$HOME/.config/arcan/store
export ARCAN_RESOURCEPATH=$HOME/files
export ARCAN_BINPATH=$PWD/result/bin/arcan_frameserver
export ARCAN_SCRIPTPATH=$PWD/result/share/arcan/scripts
export ARCAN_LOGPATH=$HOME/.config/arcan/logs
export ARCAN_STATEPATH=$HOME/.config/arcan/state
export ARCAN_FONTPATH=/run/current-system/sw/share/X11-fonts
```
I created all the directories in $HOME which are referenced in the variables.

I don't have a package for Durden.  I installed it by cloning it off github and then making a symbolic link to its `durden` subdirectory from `$HOME/.config/arcan/appl`.

I'm running this on a laptop with Intel graphics, and have been working on it in a virtual terminal with my x session left running in another.  The one time I switched back to xserver without killing arcan first, it hung my laptop.
