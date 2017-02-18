From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix byobu, closes #14443
Date: Sat, 18 Feb 2017 05:08:27 +0000
Message-ID: <22774.c280822637@nixpkgs.nixlore.dev>
In-Reply-To: <22774@nixpkgs.nixlore.dev>
References: <22774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22774#issuecomment-280822637
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin sure, I'll clean it up after we finish making it work well.

@FRidh I tried using your `newt` branch. It doesn't seem to work with byobu-config and I think I know why roughly:
```
 ryantm@home1 ~/p/nixpkgs (byobu)$ NIX_PATH=nixpkgs=. nix-shell --pure -p byobu                                                                                                                                     

[nix-shell:~/p/nixpkgs]$ byobu -v
/nix/store/g896qmsijwdg56046kbwxd5spa9j4j6g-byobu-5.115/bin/byobu: line 49: locale: command not found
byobu version 5.115
tmux: need UTF-8 locale (LC_CTYPE) but have ANSI_X3.4-1968

[nix-shell:~/p/nixpkgs]$ byobu-config

[nix-shell:~/p/nixpkgs]$ exit
ryantm@home1 ~/p/nixpkgs (byobu)$ NIX_PATH=nixpkgs=. nix-shell  -p byobu

[nix-shell:~/p/nixpkgs]$ byobu-config
ERROR: Could not import the python snack module

[nix-shell:~/p/nixpkgs]$ cat `which byobu-config`
#!/nix/store/b3hnjqy2py1hbh364i6jj6jmh9ajm79l-bash-4.4-p5/bin/sh -e
#
#    byobu-config - interactive byobu configuration wrapper script
#    Copyright (C) 2013-2014 Dustin Kirkland
#
#    Authors: Dustin Kirkland <kirkland@byobu.org>
#
#    This program is free software: you can redistribute it and/or modify
#    it under the terms of the GNU General Public License as published by
#    the Free Software Foundation, version 3 of the License.
#
#    This program is distributed in the hope that it will be useful,
#    but WITHOUT ANY WARRANTY; without even the implied warranty of
#    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#    GNU General Public License for more details.
#
#    You should have received a copy of the GNU General Public License
#    along with this program.  If not, see <http://www.gnu.org/licenses/>.

PKG="byobu"
[ -z "${BYOBU_PREFIX}" ] && export BYOBU_PREFIX="/nix/store/g896qmsijwdg56046kbwxd5spa9j4j6g-byobu-5.115" || export BYOBU_PREFIX
. "${BYOBU_PREFIX}/lib/${PKG}/include/common"

${BYOBU_PYTHON} "${BYOBU_PREFIX}/lib/${PKG}/include/config.py"
```
In an impure shell, byobu-config seems to be discovering my system python install and snack isn't there of course. When I use a pure shell, it finds the correct python environment and works! (Maybe this is why python.withPackages (ps: [newt]) didn't work for us before?)
