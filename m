From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam / steam-run: make it possible / document how to override steamrt dependencies
Date: Fri, 03 Apr 2020 17:11:43 +0000
Message-ID: <32881.c608557588@nixpkgs.nixlore.dev>
In-Reply-To: <32881@nixpkgs.nixlore.dev>
References: <32881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32881#issuecomment-608557588
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fghibellini that didn't work for me, but
```
#!/bin/bash

(
	cd "$( dirname "${BASH_SOURCE[0]}" )"
	export LD_PRELOAD=
	export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:.
	./deadcells detect.hl
	./deadcells
)
```
did work.
