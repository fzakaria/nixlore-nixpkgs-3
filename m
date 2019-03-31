From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: openjdk: 11.0.2 -> 12
Date: Sun, 31 Mar 2019 14:07:13 +0000
Message-ID: <58602.c478345057@nixpkgs.nixlore.dev>
In-Reply-To: <58602@nixpkgs.nixlore.dev>
References: <58602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58602#issuecomment-478345057
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does remove 11 and move all packages that used 11 forward to 12, yeah.  I think this is where we ought to be heading ...

Oracle has been pretty clear in their communications that the recommended path is to move onto each new 6-month release as quickly as possible.  I view the LTS releases as targeted at risk-averse corporate users, who've got the time to invest in big migration projects every 3-4 years (for each LTS release).  I don't think nixpkgs is either that risk-averse or able to make those periodic large investments.  :)

I think the goal ought to be that `pkgs.jdk` & `pkgs.openjdk` refer to the latest release, and that most other packages in nixpgks that use Java should refer to these.  (I've started down that route, but it's tedious and I didn't want it to block getting 12 out there.)

This way everything by default stays on latest.  We can keep the newest LTS (and, sadly, probably 8 as well) around for those who need it, but our goal should be everything in nixpkgs uses the latest.

That said, those are longer term goals; if it's simpler for now to just add 12 alongside 11, and not move any of the dependencies forward in this PR, I'm happy to do that and tackle the rest in separate PRs.

Thanks for the reviews!
