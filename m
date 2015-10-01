From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git tags for NixOS releases
Date: Thu, 01 Oct 2015 06:12:31 +0000
Message-ID: <9009.c144630717@nixpkgs.nixlore.dev>
In-Reply-To: <9009@nixpkgs.nixlore.dev>
References: <9009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9009#issuecomment-144630717
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: Yes, it'd be nice to have "git describe" on master too, but I'm not sure the best way to do it.
1. make the final release on master (stabilize master, tag and _then_ create release-X branch)
2. create release branch, stabilize it for a while, but then tag back-in-time at the branch point (feels like cheating/lying to me :-D)
3. merge the release tag from the stable branch into master branch. (By the speed of which master diverges from stable, this will create so many conflicts that it's impractical. I just did a test...)

Hm, now that I think about it, we're talking about two different branches here, with different (recent) histories. Because the master branch technically isn't based off of the latest release (at least not the _release tag_ point), I'm not sure what kind of tag "git describe" on master really should find...? (Unless we change how we handle the release, ref. above list.)
