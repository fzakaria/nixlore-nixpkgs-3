From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Fix/clean up various ibus-engines
Date: Fri, 06 Dec 2019 02:34:38 +0000
Message-ID: <71442.r327968824@nixpkgs.nixlore.dev>
In-Reply-To: <71442@nixpkgs.nixlore.dev>
References: <71442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71442#pullrequestreview-327968824
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks, any test case would help with keeping up on these packages :+1: 
I went commit by commit, here's what I noticed.

* ibus-engines.libpinyin: 1.10.0 -> 1.11.1
Commit message needs indent fix.

* ibus-engines.anthy: clean up
I believe we should be using fetchFromGitHub for the fetch.
The commit msg has `* 1.5.11 switched from intltool to anthy`. probably meant gettext?

* ibus-engines.uniemoji: modernize
Let's use placeholder

* nixos/ibus: install D-Bus services
Not sure if I'm remembering this correctly, but could we get issues with multiple uses of
`programs.dconf.enable` in our modules?
