From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update libfprint, fprintd
Date: Wed, 23 Oct 2019 19:30:07 +0000
Message-ID: <68876.c545600329@nixpkgs.nixlore.dev>
In-Reply-To: <68876@nixpkgs.nixlore.dev>
References: <68876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68876#issuecomment-545600329
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
I try to build the master-unstable and I have a problem when fprintd is build. It seems that `automake` isn't in dependencies :
```
/build/fprintd-0.9.0/missing: line 81: automake-1.16: command not found
WARNING: 'automake-1.16' is missing on your system.
         You should only need it if you modified 'Makefile.am' or
         'configure.ac' or m4 files included by 'configure.ac'.
         The 'automake' program is part of the GNU Automake package:
         <http://www.gnu.org/software/automake>
         It also requires GNU Autoconf, GNU m4 and Perl in order to run:
         <http://www.gnu.org/software/autoconf>
         <http://www.gnu.org/software/m4/>
         <http://www.perl.org/>
make[1]: *** [Makefile:352: Makefile.in] Error 127
make[1]: Leaving directory '/build/fprintd-0.9.0/data'
make: *** [Makefile:451: check-recursive] Error 1
```
