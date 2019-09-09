From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xxdiff: drop the old qt4 version in favour of qt5
Date: Mon, 09 Sep 2019 05:16:14 +0000
Message-ID: <67498.c529303023@nixpkgs.nixlore.dev>
In-Reply-To: <67498@nixpkgs.nixlore.dev>
References: <67498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67498#issuecomment-529303023
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not what is defined in `setup.sh`

Which ```setup.sh```?

> and not what happens in practice if I set `sourceRoot` to be `source/src`

The README file is outside the source directory after it has been unpacked/copied over, but we can still get to it via ```${src}/README```.

> Additionally, we would have to patch the make files to not place the output in ```../bin```.
> Ah right, writing outside `sourceRoot` is a problem as it is still read-only. But I guess this is what the comment should say, because right now it looks strange.

I've cleaned it up. Let me know what you think.
