From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate system(3) without /bin/sh
Date: Tue, 31 Dec 2013 12:25:41 +0000
Message-ID: <1434.c31393188@nixpkgs.nixlore.dev>
In-Reply-To: <1434@nixpkgs.nixlore.dev>
References: <1434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1434#issuecomment-31393188
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From IRC yesterday ( @civodul @viric ):
```
[17:52] <shlevy> Eh I'm not sure there's really an issue with just looking up in $PATH for glibc final
[17:53] <civodul> shlevy: well, that's at least a problem for setuid binaries
[17:54] <shlevy> civodul: isn't it already gospel that system and popen shouldn't be used in setuid binaries?
[17:54] <shlevy>        Do not use system() from a program with set-user-ID or set-group-ID privileges,  because  strange
[17:54] <shlevy>        values for some environment variables might be used to subvert system integrity.  Use the exec(3)
[17:54] <shlevy>        family of functions instead, but not execlp(3) or execvp(3).  system() will not,  in  fact,  work
[17:54] <shlevy>        properly from programs with set-user-ID or set-group-ID privileges on systems on which /bin/sh is
[17:55] <shlevy>        bash version 2, since bash 2 drops privileges on startup.  (Debian uses  a  modified  bash  which
[17:55] <shlevy>        does not do this when invoked as sh.)
[17:55] <shlevy> from man 3 system :)
[17:56] <viric> setuid is chosen by users, not programmers
[17:56] <civodul> right
[17:56] <civodul> i would be very conservative here
```
