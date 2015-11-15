From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsnapshot service: Avoid package rebuild, create+use /etc/rsnapshot.conf
Date: Sun, 15 Nov 2015 22:00:20 +0000
Message-ID: <10988.c156859360@nixpkgs.nixlore.dev>
In-Reply-To: <10988@nixpkgs.nixlore.dev>
References: <10988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10988#issuecomment-156859360
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilding the rsnapshot package is pretty trivial, as it's just a Perl script.

Furthermore, rsnapshot du should work without referring to the crontab, as it is also added to environment.systemPackages. If it doesn't work for you, it might be because you added an unpatched rsnapshot to your user profile?

To be honest, I forgot why I exactly I did it this way, though. Maybe because I disliked the impurity of /etc?
