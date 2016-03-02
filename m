From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add support for *.dmg archives on OS X
Date: Wed, 02 Mar 2016 13:03:17 +0000
Message-ID: <12969.c191230484@nixpkgs.nixlore.dev>
In-Reply-To: <12969@nixpkgs.nixlore.dev>
References: <12969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12969#issuecomment-191230484
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, unpackPhase is only using file extensions. Would it be possible to use magic numbers as well? I think file is available on every machine. In the end, it's going to be difficult to distinguish a .tar.gz file from a .dmg[.gz] file. Checking magic numbers and using file's mimetype output could be the way to go.
