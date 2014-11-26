From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: don't enable Infinality unconditionally
Date: Wed, 26 Nov 2014 20:52:23 +0000
Message-ID: <5140.c64708920@nixpkgs.nixlore.dev>
In-Reply-To: <5140@nixpkgs.nixlore.dev>
References: <5140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5140#issuecomment-64708920
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c Yes, those substitutions are the problem. With the Fontconfig version in `unstable`, it was possible to override these settings by providing a dummy file at `/etc/fonts/infinality/infinality.conf` which was a valid Fontconfig file with no directives. Fontconfig would load that file instead of the default. You could also put your own override settings there, but just the empty file wolud disable Infinality. Something about how we load files from `/etc/fonts/2.11` for the new Fontconfig breaks that, though.
