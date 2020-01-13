From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svxlink: init at 19.09.1
Date: Mon, 13 Jan 2020 14:31:52 +0000
Message-ID: <76990.c573690788@nixpkgs.nixlore.dev>
In-Reply-To: <76990@nixpkgs.nixlore.dev>
References: <76990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76990#issuecomment-573690788
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm it builds and everything in `/bin` runs.
Qtel is properly wrapped but so are all other tools. Is this necessary? I think that only Qtel is a Qt application. In that case you should disable the hook and manually wrap `Qtel`. See for example [arx-liberatis](https://github.com/NixOS/nixpkgs/blob/7becdb2363ab72847866adbce564b1577de2097a/pkgs/games/arx-libertatis/default.nix#L41) package if you don't know how.

Also I noticed is this error when running `bin/svxlink`

    TclVoiceMail: *** ERROR: The spool directory (/nix/store/p0csgl15hlgamcwqw3cinqbjafhm4wnq-svxlink-19.09.1/var/spool/svxlink/voice_mail) is not writable by the current user or does not exist.

I'm not sure whether it can be ignored (because I haven't configured it) or the software needs some patching to change this path.
