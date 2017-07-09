From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p qt5.qtbase drops files into my current directory
Date: Sun, 09 Jul 2017 15:48:32 +0000
Message-ID: <27174.c313927847@nixpkgs.nixlore.dev>
In-Reply-To: <27174@nixpkgs.nixlore.dev>
References: <27174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27174#issuecomment-313927847
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One could start by changing the qmake hook from doing "mkdir x" (fails on 2nd invokation) to "rm -rf x; mkdir x".

Wait wait, can we first clarify _why_ this should put _anything_ into my directory?

Ideally I'd really not have it put anything into my current directory (also, there is no guarentee that I can even write into the current directory; I could be in `/`), and I certainly wouldn't want it to delete anything from it.
