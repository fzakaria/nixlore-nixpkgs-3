From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-update-activation-environment is broken
Date: Thu, 27 Feb 2020 18:02:51 +0000
Message-ID: <17943.c592096443@nixpkgs.nixlore.dev>
In-Reply-To: <17943@nixpkgs.nixlore.dev>
References: <17943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17943#issuecomment-592096443
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would notice that the problem is same when you remove a package, the service file is removed from ~/.nix-profile/share/dbus-1/services but the service still remain activate. Notice that if the service is required by another package you install, org.gna.home.a2jmidid.service for the cadence example, it will not be installed in the ~/.nix-profile/share/dbus-1/services/ directory anyway, so we need mecanism to manage that well, nowaday, package depends more and more on service that statics files.

no more chance with 
`dbus-send --print-reply --session --type=method_call --dest=org.freedesktop.DBus / org.freedesktop.DBus.ReloadConfig`
