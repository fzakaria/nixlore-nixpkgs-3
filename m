From: "cyraxjoe" <cyraxjoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set man page path correctly
Date: Wed, 26 Apr 2017 20:08:16 +0000
Message-ID: <23601.c297526286@nixpkgs.nixlore.dev>
In-Reply-To: <23601@nixpkgs.nixlore.dev>
References: <23601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23601#issuecomment-297526286
X-GitHub-Login: cyraxjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason why the default setup work for some, is because the debian version of man looks for the relative paths to the binary:  `../man`, `man`, `../share/man`, or `share/man`.

You can see the messages when you do: `man -d nix-env`

The feature was introduced in `2.5.7-1`, see: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=505465  

Relevant function: https://github.com/giraldeau/man-db-2.6.3/blob/master/src/manp.c#L915-L926

And is also briefly mentioned in the changelog: http://metadata.ftp-master.debian.org/changelogs/main/m/man-db/unstable_changelog
>    Do what the user probably means when the full path to an executable is given as an argument (closes: #505465).

It seems that configuring the `MANPATH` is the easiest ways to not rely on that feature.
