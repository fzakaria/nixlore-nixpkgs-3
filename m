From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11docker: init at 5.4.1
Date: Fri, 15 Feb 2019 16:15:08 +0000
Message-ID: <55723.c464107263@nixpkgs.nixlore.dev>
In-Reply-To: <55723@nixpkgs.nixlore.dev>
References: <55723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55723#issuecomment-464107263
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gui fails with

Output of `x11docker-gui`
```
Usage: grep [OPTION]... PATTERN [FILE]...
Try 'grep --help' for more information.
/nix/store/q3ka7ydgcx2ngwyhxf705a3c9nm38jq5-x11docker-5.4.1/bin/.x11docker-gui-wrapped: line 119: command: --: invalid option
command: usage: command [-pVv] command [arg ...]
sed: can't read /usr/share/X11/xkb/rules/base.lst: No such file or directory
x11docker-gui: Did not find executeable 'kaptain'.
If your distribution does not provide package kaptain (>=0.73), look at
kaptain repository:   https://github.com/mviereck/kaptain
Fallback: Will try to use image x11docker/kaptain.

/nix/store/q3ka7ydgcx2ngwyhxf705a3c9nm38jq5-x11docker-5.4.1/bin/.x11docker-gui-wrapped: line 837: export: `Options:': not a valid identifier
/nix/store/q3ka7ydgcx2ngwyhxf705a3c9nm38jq5-x11docker-5.4.1/bin/.x11docker-gui-wrapped: line 839: /share/stdin: No such file or directory
```
It appears we need to package kaptain for that gui, so why not just disable that for now? The command line client is (at least to me) the most interesting part of x11docker.
