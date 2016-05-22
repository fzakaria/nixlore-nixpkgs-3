From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bluetooth` command in tlp package fails due to wrapper?
Date: Sun, 22 May 2016 21:10:05 +0000
Message-ID: <15631.c220856631@nixpkgs.nixlore.dev>
In-Reply-To: <15631@nixpkgs.nixlore.dev>
References: <15631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15631#issuecomment-220856631
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, argv0 set by "exec -a" is defeated by the spawning of the final shell process. I guess argv0 for the process that interprets that "case $self in ..." is ".bluetooth-wrapped" or something like that.

I really hope we eventually come up with a wrapping technique that doesn't break as much as the current one does.
