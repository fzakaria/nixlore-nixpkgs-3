From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem: better error when multiple gemspecs found
Date: Thu, 05 Apr 2018 15:31:47 +0000
Message-ID: <38473.c378977310@nixpkgs.nixlore.dev>
In-Reply-To: <38473@nixpkgs.nixlore.dev>
References: <38473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38473#issuecomment-378977310
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another approach could be to pass `--ignore-dependencies` to `gem install` so that it will never install dependencies.  This will cause things to break in a different way (since the required dependencies are still missing), but it might be cleaner.  After all, it will prevent `gem install` from downloading extra gems in the first place.

EDIT: oh wait, we already do this.  in which case, I have no idea why I'm getting multiple gemspecs in the first place. I'll close this and raise an issue instead.
