From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PyQwt which installs into PyQt4 but fails because of cyclic dependencies
Date: Wed, 11 Mar 2015 10:29:28 +0000
Message-ID: <4904.c78238600@nixpkgs.nixlore.dev>
In-Reply-To: <4904@nixpkgs.nixlore.dev>
References: <4904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4904#issuecomment-78238600
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this matter is currently on my 'low priority list'. but **the repositories of pyqwt have been moved to github** (from CVS to GIT) **with the current maintainers blessings**. this is only a first step and now we have to figure a way on how to solve this issue. there are two possible ways:
1. rewrite pyqwt in a way that it is NOT an extension of pyqt but a standalone extension 
2. rewrite pyqwt to make it a 'real' part of pyqt so that it is a 'optional' feature of pyqt. this would mean that we have to get pyqwt into pyqt.

what we have to solve is this:
**currently pyqwt's installation routine has a mutual dependency on pyqt as it stateflly wants to write to the pyqt folder which will fail on nixos and should be considered a highly critical practice in general!**

right now i'm not sure what the best way of doing things here is.
