From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-app-engine-python-sdk: init at 1.9.35
Date: Thu, 26 May 2016 04:10:55 +0000
Message-ID: <14237.c221772879@nixpkgs.nixlore.dev>
In-Reply-To: <14237@nixpkgs.nixlore.dev>
References: <14237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14237#issuecomment-221772879
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a little progress by explicitly adding the sqlite3 module to `PYTHONPATH`, but that led another import failure (`time`). Appengine does some weird stuff with the python path, and I'm afraid it's a bit of a hornets' nest. I've given up.

This PR is working as is. The only remaining issue was that it depends on `python27Full`. Personally I'm in favor of merging it, as it seems better than nothing to me. @FRidh, please let me know which way you'd like to go.
