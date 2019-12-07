From: "teal77" <teal77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Sat, 07 Dec 2019 07:26:56 +0000
Message-ID: <36759.c562823838@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-562823838
X-GitHub-Login: teal77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem is we need a writable directory after install. Flutter needs to write to its lockfile every time it is run. $TMPDIR would work during build, but then we'd need to patch the source again to change it somewhere else.
I'm using $HOME/.cache/flutter but it needs to be created manually after install which isnt very nice. Flutter source code could be modified to create the cache dir if it doesnt exist. But I'm trying to keep the patches to a minimum.
