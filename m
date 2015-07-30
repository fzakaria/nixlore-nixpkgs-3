From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmatrix: init at 1.2a
Date: Thu, 30 Jul 2015 00:31:50 +0000
Message-ID: <9049.c126139290@nixpkgs.nixlore.dev>
In-Reply-To: <9049@nixpkgs.nixlore.dev>
References: <9049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9049#issuecomment-126139290
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum, strange. Here I don't see any suspect call to a FHS dir. I will dig into it now.

Edit:
As far as I saw, it complains with some hardcoded FHS-like paths and dirs. But they are invisible to the environment, after all. Here in my local machine it compiles and runs without problems. The install directory contains only cmatrix binary and cmatrix.1.gz manpage.
However, the Makefile contains a command to locate X11 fonts and install them. 

Maybe it is some problem with travis?
