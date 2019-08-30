From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xxdiff: drop the old qt4 version in favour of qt5
Date: Fri, 30 Aug 2019 11:44:07 +0000
Message-ID: <67498.c526570585@nixpkgs.nixlore.dev>
In-Reply-To: <67498@nixpkgs.nixlore.dev>
References: <67498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67498#issuecomment-526570585
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Because if we set ```sourceRoot```, only the ```src``` directory gets copied over to the build directory so we no longer have access to the README that needs copying in at install time. 

This is not what is defined in `setup.sh`, and not what happens in practice if I set `sourceRoot` to be `source/src`

>Additionally, we would have to patch the make files to not place the output in ```../bin```.

Ah right, writing outside `sourceRoot` is a problem as it is still read-only. But I guess this is what the comment should say, because right now it looks strange.
