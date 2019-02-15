From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11docker: init at 5.4.1
Date: Fri, 15 Feb 2019 17:52:33 +0000
Message-ID: <55723.c464139971@nixpkgs.nixlore.dev>
In-Reply-To: <55723@nixpkgs.nixlore.dev>
References: <55723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55723#issuecomment-464139971
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there is anything needed to adjust x11docker for NixOS, please tell me. I once did some basic test runs in a NixOS VM, but did not check out all possible setups.

I didn't read through the entire `x11docker-gui` script, but I guess that most of the problems occur since NixOS isn't fully FHS-compliant and e.g. doesn't have a standard `/usr` directory (except for `/usr/bin/env`) because of its special behavior.

Most of the occurrences can be solved by a simple `substitute(InPlace)`. I don't know though, how much effort it'll take to package `kaptain`.
