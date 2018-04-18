From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-openid: init at 2.2.5
Date: Wed, 18 Apr 2018 15:37:52 +0000
Message-ID: <38788.c382431069@nixpkgs.nixlore.dev>
In-Reply-To: <38788@nixpkgs.nixlore.dev>
References: <38788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38788#issuecomment-382431069
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh that claim about «more than one» is an idealistic dream which doesn't correspond to what actually happens with TeXLive, LibreOffice etc. Using it as a gatekeeping criteria seems a bit too much to me.

@timokau has already managed to create a working Sage package, but Sage bundles everything and that creates quite a bit of pain so the goal is to make it behave by using system-wide packages for dependencies. «Keep it local» in this case will end up meaning a `sage/default.nix`-local package definition.

Also, I think that judging whether the software — that still works — is useful by whether it keeps changing all the time is just making the bit rot problem worse.

I do agree with your policy of marking things as broken if problems arise and are not fixed quickly by somebody, but in case of a Sage dependency it is quite likely that once there are actual problems there will be either a patch or a Sage version not needing the package (in this case dropping sounds completely natural)
