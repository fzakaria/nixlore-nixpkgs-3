From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undervolt: service contains "unrecognized arguments"
Date: Wed, 10 Jul 2019 14:23:14 +0000
Message-ID: <64475.c510082907@nixpkgs.nixlore.dev>
In-Reply-To: <64475@nixpkgs.nixlore.dev>
References: <64475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64475#issuecomment-510082907
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I rebuilt my system using `beff2f8d75e` and it reproduces. The spaces in the unit file are intact.

`systemd` behaviour has changed, then; someone should find out whether this is a bug. Pinging @flokli @worldofpeace @fpletz - does anyone have an idea?

 In any case, I think it would be better if the NixOS module didn't produce output like this.

@VlivesRaw hopefully you can work around it by configuring `services.undervolt.tempBat`, so that the last line is no longer only whitespace.
