From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsnapshot service: Avoid package rebuild, create+use /etc/rsnapshot.conf
Date: Wed, 24 Feb 2016 16:22:53 +0000
Message-ID: <10988.c188333281@nixpkgs.nixlore.dev>
In-Reply-To: <10988@nixpkgs.nixlore.dev>
References: <10988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10988#issuecomment-188333281
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is indeed not the way to go because that path may be altered or overridden.
Generating and passing the `/nix/store/...-configuration` file as a `-c` argument is the most used pattern in nixos and should be used here.

Overriding the derivation argument is indeed not the way to go, simply because it requires to maintain the possibility to set that argument in the derivation itself. The patch was introduced in #1045 to ensure that rsnapshot uses /etc/rsnapshot.conf by default.

I believe that rsnapshot now uses /etc/rsnapshot.conf by default, and has the --sysconfdir option.

@Shados, would you mind updating your pull-request to use the `-c` option to rsnapshot to pass the configuration file instead of environment.etc."rsnapshot.conf"
You could also cleanup the rsnapshot derivation to remove the uneeded patches and stuff (revert #1045), but that is not mandatory.

That would be merged immediately :-).
