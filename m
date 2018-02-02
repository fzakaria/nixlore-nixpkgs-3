From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xkbvalidate does not consult the services.xserver.xkbDir option
Date: Fri, 02 Feb 2018 00:17:05 +0000
Message-ID: <31138.c362445324@nixpkgs.nixlore.dev>
In-Reply-To: <31138@nixpkgs.nixlore.dev>
References: <31138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31138#issuecomment-362445324
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came across the same issue today while helping a friend migrating to NixOS..

Instead of pointing xkbDir to a path we created a derivation of `xkeyboard-config` which contained the additional files required. My current workaround will be to override the dependencies of `xkb-validate` so that the derived `xkeyboard-config` is used while the remaining parts of the system will just the standard version...
Not very satisfying but that is the easiest solution that I could come up with.
