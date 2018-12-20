From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.pyqt5: 5.10.1 -> 5.11.3
Date: Thu, 20 Dec 2018 22:18:29 +0000
Message-ID: <49400.c449153512@nixpkgs.nixlore.dev>
In-Reply-To: <49400@nixpkgs.nixlore.dev>
References: <49400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49400#issuecomment-449153512
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this has landed to master.

@nyanloutre I can still reproduce your issue. I think you are on the right track about solving this. It seems like your last problem is because `sip.so` needs to be in the same directory with the rest of PyQt5 module in order for it to be loadable. If they are in separate prefixes, then you'll only be able to load either `PyQt5.sip` or the real `PyQt5.<stuff>` depending on whichever instance of `PyQt5` module is discovered first. I think you could just make so that necessary parts of modified `pythonPackages.sip` are copied over in `postInstall` of the pyqt5.
