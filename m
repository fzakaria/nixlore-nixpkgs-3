From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 loses contents of "default" profile again
Date: Fri, 11 Jan 2019 13:47:49 +0000
Message-ID: <53448.c453521617@nixpkgs.nixlore.dev>
In-Reply-To: <53448@nixpkgs.nixlore.dev>
References: <53448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53448#issuecomment-453521617
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, saw it once more when logging out. It looks like the same kind of failure. The systemd user PATH was broken (ie. inherited from GDM). I had spotify playing and it continued until I had logged in again, so it looks like some sort of failure to clean up properly, though I don't get why https://github.com/NixOS/nixpkgs/pull/48517 doesn't catch it properly.

Logging out and in again got me a working environment. Tried to reproduce a few times with spotify and a some other applications running, but no «luck».
