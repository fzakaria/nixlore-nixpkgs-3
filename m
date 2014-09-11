From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build poppler
Date: Thu, 11 Sep 2014 12:01:24 +0000
Message-ID: <4029.c55253939@nixpkgs.nixlore.dev>
In-Reply-To: <4029@nixpkgs.nixlore.dev>
References: <4029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4029#issuecomment-55253939
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's also building the qt4 package. Weird. Are you building in chroot? Maybe poppler is finding the qt4 library dependency somehow. It should be disabled by default with `--disable-poppler-qt4` to avoid side effects from a non-chrooted environment.
