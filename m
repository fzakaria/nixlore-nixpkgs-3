From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sudo kate configuration.nix &` not asking for sudo permissions
Date: Sat, 23 Feb 2019 06:44:18 +0000
Message-ID: <56230.c466622823@nixpkgs.nixlore.dev>
In-Reply-To: <56230@nixpkgs.nixlore.dev>
References: <56230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56230#issuecomment-466622823
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider:
* Running `sudo -v` first, so your credentials are cached
* `sudo -b kate configuration.nix` -- runs the cmand in the background, but the job won't be controllable with normal shell job control.  I'd guess that's okay for this usage.
* `sudo -A kate configuration.nix` -- untested but idea is it'll prompt you via graphical method so being unable to prompt you on your terminal isn't fatal.

Anyway this is expected behavior-- sudo can't ask for your password in the usual way because it's backgrounded.  I am a bit surprised it doesnt complain or something? Anyway hope this helps, let us know if there's still a problem.
