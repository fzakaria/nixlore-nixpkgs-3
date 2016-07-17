From: "sg2002" <sg2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lm-sensors sensord is not currently available
Date: Sun, 17 Jul 2016 14:38:51 +0000
Message-ID: <17040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17040
X-GitHub-Login: sg2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lm-sensors provides a daemon for logging its data called sensord.

The [current lm-sensors package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/lm-sensors/default.nix) does not compile it.

Not sure whether it should be made available as a part of lm-sensors package, or made into a separate package, since, even though it's a part of lm-sensors source code, it adds an extra dependency on rrdtool. 

I was able to build it as a part of lm-sensors. I've added rrdtool to buildinputs and then "PROG_EXTRA=sensord" to makeFlagsArray.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17040
