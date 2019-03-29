From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-6.1.5.2 is broken (fails to open any files)
Date: Fri, 29 Mar 2019 19:50:21 +0000
Message-ID: <57957.c478128248@nixpkgs.nixlore.dev>
In-Reply-To: <57957@nixpkgs.nixlore.dev>
References: <57957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57957#issuecomment-478128248
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was optimising for the chance of having a reproduction I can run locally, so Nixpkgs locale archive was better; but indeed it should be OK (most of the time — if glibc upgrades locale-archive format, all bets are off) to use the system one.

I would generally say that Nixpkgs + interactive programs → please set `$LOCALE_ARCHIVE`. 

Are there any remaining problems with `$LOCALE_ARCHIVE` set?
