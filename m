From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R has a large number of superfluous dependencies.
Date: Thu, 24 Nov 2016 21:07:59 +0000
Message-ID: <20695.c262844733@nixpkgs.nixlore.dev>
In-Reply-To: <20695@nixpkgs.nixlore.dev>
References: <20695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20695#issuecomment-262844733
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure that multiple outputs would be sufficient, since the interpreter needs to link (or not link) 
against several different libraries for X11 support. Are you suggesting that there be multiple outputs, each with its own R interpreter with different integrations linked in?

In e.g. Python the `tkinter` module of the standard library requires `libX11`. It's just a Python module, so Python can be used without it, and therefore we can put it into another store path without breaking Python. Maybe the same goes for R, I don't know. If this cannot be done with R, then it would be nice to have parameters for the different options to support.
