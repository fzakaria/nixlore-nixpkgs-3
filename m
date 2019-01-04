From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: groff PDF driver is broken
Date: Fri, 04 Jan 2019 23:17:28 +0000
Message-ID: <53056.c451597646@nixpkgs.nixlore.dev>
In-Reply-To: <53056@nixpkgs.nixlore.dev>
References: <53056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53056#issuecomment-451597646
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-(

Just not moving the `.tmac` and DESC fixes the command in the description of this issue, but I'm not sure if it breaks some of the other, perl-using commands. At a glance, at least some know their own paths as well as that of the `groff` binary, but I'm not sure how each is used.

Symlinking the macro and font description files instead might work if both the Perl programs and the groff binary expect to be able to find those files relative to their own locations. But maybe there's a [better way](https://www.gnu.org/software/groff/manual/html_node/Font-Directories.html) to just set those locations when we build groff.

I'm playing with those options right now.

Edited to add: [groff's included `test-groff` script](https://github.com/unofficial-mirror/groff/blob/master/test-groff.in) suggests that a wrapper would be simple, as well, although maybe messing with environment variables to get this to work right again is not desirable.
