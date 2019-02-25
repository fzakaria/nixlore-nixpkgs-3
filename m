From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: avoid xorg build dependency
Date: Mon, 25 Feb 2019 15:11:46 +0000
Message-ID: <56066.c467047811@nixpkgs.nixlore.dev>
In-Reply-To: <56066@nixpkgs.nixlore.dev>
References: <56066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56066#issuecomment-467047811
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid I fail to see the benefit of this. `lndir` is only 21kB and depends on nothing execept `glibc`. 
Due to lazy eval, `xorg` isn't pulled in by `lndir`. 
Current code (with `lndir`) is much shorter and easier to read.
