From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Steam openssl fix
Date: Tue, 21 Feb 2017 21:00:09 +0000
Message-ID: <23034.c281478553@nixpkgs.nixlore.dev>
In-Reply-To: <23034@nixpkgs.nixlore.dev>
References: <23034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23034#issuecomment-281478553
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I don't think it's worth it.  It would suppress the warning, but the steam client is 32-bit only, and most games these days are 64-bit, so it would be at the expense of an increased chance of the preload causing a problem.

An alternative would be to build `/usr/lib/libsteamopensslhack.so` and `/usr/lib64/libsteamopensslhack.so` in the steam FHS.  The latter would do nothing, and the former would check it's loaded into the steam client process, and load openssl in it's constructor.  You'd set `LD_PRELOAD=/usr/$LIB/libsteamopensslhack.so`.  That should result in no warnings and very little chance of side effects, but is it worth the trouble?  The warnings are in the stderr of a GUI app, and I haven't encountered any side effects yet (still needs testing with a few more games).
