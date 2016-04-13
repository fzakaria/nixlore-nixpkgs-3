From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbox-cli: minor refactoring to play nice with dropbox
Date: Wed, 13 Apr 2016 14:17:34 +0000
Message-ID: <14077.c209468460@nixpkgs.nixlore.dev>
In-Reply-To: <14077@nixpkgs.nixlore.dev>
References: <14077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14077#issuecomment-209468460
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg in principle, I don't think I'd have a problem with it. But before doing so, let's take a step back and think about why that file collision even matters:
- `dropbox` puts its binary in `/bin`
- people sometimes put `dropbox`, as well as `dropbox-cli` in their system profile

I see two avenues, possibly leading to a solution:
- encourage people not to put `dropbox` onto their system profile, but `dropbox-cli`
  - this could be done by `dropbox -> dropboxd` and `dropbox-cli -> dropbox` on the package level
- move the daemon binary
  - to either `/bin/dropboxd` or `/share/dropbox/dropbox`

## Points of interest
- does installing just `dropbox` even work? What are the use cases?
- what entry points other than `dropbox-cli` do people use into `dropbox`? a `.desktop` file?
- are there any scripts that would be broken by replacing `<dropbox>/bin/dropbox` with `<dropbox-cli>/bin/dropbox`
