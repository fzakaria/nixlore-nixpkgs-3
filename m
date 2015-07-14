From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Popcorn time changed their package format / download source
Date: Tue, 14 Jul 2015 17:58:57 +0000
Message-ID: <8800.c121323901@nixpkgs.nixlore.dev>
In-Reply-To: <8800@nixpkgs.nixlore.dev>
References: <8800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8800#issuecomment-121323901
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin This package is a bit trickier. It relies on npm, grunt and bower. These steps mostly download and bundles HTML/JS/CSS source code. The NixOS package just took the packaged HTML/JS/CSS and combines it with the `nw` binary that is in NixOS already, skipping the npm, grunt and bower steps. Maintaining the npm, grunt and bower steps was a bit of a pain, that's why we chose to use the binary (ie. pre-packaged) one.

@MasseGuillaume I'll give your version of the source package a try.
