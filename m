From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picard broken at run-time: Could not find the Qt platform plugin "xcb" in ""
Date: Sat, 03 Aug 2019 16:02:49 +0000
Message-ID: <65776.c517935401@nixpkgs.nixlore.dev>
In-Reply-To: <65776@nixpkgs.nixlore.dev>
References: <65776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65776#issuecomment-517935401
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed in #65836

Unfortunately, it is not. Using revision 0fd978baf77e15c4eb9ba7a54111c340b0730b8f I get:

~~~
$ nixpkgs-build -A picard
/nix/store/vkkfivbr5fwiwwzg7v4gxmbbx0cv66xy-picard-2.1.3
$ /nix/store/vkkfivbr5fwiwwzg7v4gxmbbx0cv66xy-picard-2.1.3/bin/picard
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

zsh: abort      /nix/store/vkkfivbr5fwiwwzg7v4gxmbbx0cv66xy-picard-2.1.3/bin/picard
~~~
