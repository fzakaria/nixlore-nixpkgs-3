From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoneminder: Path Fix
Date: Sat, 28 Nov 2020 19:37:53 +0000
Message-ID: <83261.c735281371@nixpkgs.nixlore.dev>
In-Reply-To: <83261@nixpkgs.nixlore.dev>
References: <83261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83261#issuecomment-735281371
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last I tried the zoneminder module wasn't working that well either. Among other things these problems turned up:

- The nginx configuration is assuming, that it is the default_server 
- The nginx configuration sets a default listen statement, defaulting to IPv4 only
- The `services.zoneminder.port` option used with nginx makes nginx listen on port 8095 by default.
- Much of the webinterface was only working intermittently, the logs spewed warnings and errors

I can reinstall zoneminder to give a better picture, but unless someone maintains this, I don't think this is in a very usable state.

@peterhoeg What are you using instead?
