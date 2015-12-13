From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flashplayer is not using archives
Date: Sun, 13 Dec 2015 12:56:37 +0000
Message-ID: <11571.c164255402@nixpkgs.nixlore.dev>
In-Reply-To: <11571@nixpkgs.nixlore.dev>
References: <11571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11571#issuecomment-164255402
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the case of Flash Player is extreme one w.r.t its fame for vulnerabilities using changing source URL for a package seems is a very bad practice in my opinion. It doesn't reach a big part of the target audience with the message:
1. People who do the channel upgrade shortly after it's pushed (chance of hash changed is low at this point)
2. People who do updates rarely, preferring to stay on same `nixpkgs` for a long time.

It also is frustrating to get a hash mismatch during channel upgrade -- what is user expected to do at this point? I was forced to explain to a friend how to do `nixpkgs` checkout and cherry-pick a patch from `master` due to this bug recently -- I imagine other people would be much less patient, especially when no "so what do I do now" guide is available.
