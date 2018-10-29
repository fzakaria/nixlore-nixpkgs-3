From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: clean up
Date: Mon, 29 Oct 2018 00:56:33 +0000
Message-ID: <49254.c433759284@nixpkgs.nixlore.dev>
In-Reply-To: <49254@nixpkgs.nixlore.dev>
References: <49254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49254#issuecomment-433759284
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, the main problem is that last time I checked you couldn't disable that plugin in the settings if remmina was compiled with it enabled, hence remmina would essentially force you to run gnome-keyring (or KDE equivalent) when it can work perfectly fine without it.

I.e. with that plugin enabled you can't make remmina store passwords in plaintext which is actually desirable in some cases (e.g. when the real secrets are ssh keys and gnome-keyring dialogs are just a nuisance).

It might be sufficient to just remove libsecret from the inputs now, though. But last time I checked you had to fix the CMakeLists.txt too.
