From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amarok is unusable
Date: Fri, 01 Jul 2016 01:18:46 +0000
Message-ID: <15264.c229831295@nixpkgs.nixlore.dev>
In-Reply-To: <15264@nixpkgs.nixlore.dev>
References: <15264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15264#issuecomment-229831295
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you're right.  I thought about trying to hunt down such packages and make an analogous change for all of them, but wasn't really sure how to do it.

I did try changing `mariadb/default.nix` to set `DEFAULT_MYSQL_HOME` to `$out`, and that at least did _not_ result in an infinite recursion / self-reference loop as someone had reported in one of the other issues.  But, it was going to rebuild a _ton_ of stuff and, since I'm working through other issues as well right now, I didn't want to wait for that.  I think if someone has the time to let that rebuild run in the background, it's worth a try, though.
