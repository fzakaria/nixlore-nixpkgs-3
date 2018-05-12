From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: fix binutils path on Darwin
Date: Sat, 12 May 2018 15:49:51 +0000
Message-ID: <40360.c388564050@nixpkgs.nixlore.dev>
In-Reply-To: <40360@nixpkgs.nixlore.dev>
References: <40360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40360#issuecomment-388564050
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. Adding `which` to the test in #34766 works. My bad.
However, this does not solve another problem in which `which otool` calls `/usr/bin/otool` in a user environment. I think we have two options: to add the subs or to use `propagatedUserEnvPkgs`, maybe?
