From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: fix #16641 again, undoing part of 07fc652
Date: Fri, 05 Aug 2016 05:39:08 +0000
Message-ID: <17487.c237760083@nixpkgs.nixlore.dev>
In-Reply-To: <17487@nixpkgs.nixlore.dev>
References: <17487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17487#issuecomment-237760083
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're of course right about the drivers that have their own package.  However, if you specify a driver (like modesetting) that doesn't have a `xf86video${name}` package or an entry in `knownVideoDrivers`, then it will be silently ignored.  Do you think there will be problems if we throw an exception for unknown drivers so this cannot happen again?

@Ptival Is there a reason that you closed this PR?  If you no longer want to work on it, I'll push a fix later today.
