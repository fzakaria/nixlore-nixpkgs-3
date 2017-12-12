From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox crashes some time after syncing files
Date: Tue, 12 Dec 2017 18:19:45 +0000
Message-ID: <31929.c351139967@nixpkgs.nixlore.dev>
In-Reply-To: <31929@nixpkgs.nixlore.dev>
References: <31929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31929#issuecomment-351139967
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may have a workaround. One previous version that was working for me was 38.4.27. According to reports here, 39.4.49 and 40.4.46 may be broken. (The version listed in the nixpkgs tree is not reliable, because the system auto-updates using your `~/.dropbox-dist` directory).

If you can get the working version installed in your `~/.dropbox-dist`, you can prevent the auto-update by removing write permission. I actually did `sudo chown -R root ~/.dropbox-dist`, but maybe just a `chmod -w` would be the same.

It seems that if it can't write to that directory, it will avoid the auto-update. However, you do need *some* version installed in that directory or it won't start. Yuck.

The idea came from this thread: https://www.dropboxforum.com/t5/Dropbox/Disable-automatic-updates/idi-p/2835
