From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm: fails to start with xauth error
Date: Sat, 10 Oct 2015 16:20:22 +0000
Message-ID: <10211.c147103607@nixpkgs.nixlore.dev>
In-Reply-To: <10211@nixpkgs.nixlore.dev>
References: <10211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10211#issuecomment-147103607
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking at this some more:
- Per https://bugreports.qt.io/browse/QTBUG-24831, the reported file properties are always the target of the symlink, even if it's Windows and the documentation explicitly states that links are not dereferenced. So in our case we get msecs=1 in the Nix store. In contrast, the symlink has a useful timestamp, but this is not accessible at all through the Qt API.
- QDateTime is initialized to a "null" date/time, which is 0 msecs after the epoch, but in local time. This then gets converted to UTC, giving msecs=60_60_1000*7, which is larger than 1, so the file is not loaded.

So, removing the check is the only reasonable option, modulo hacking Qt.
