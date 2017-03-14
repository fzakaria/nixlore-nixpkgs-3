From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyter Notebook has no kernels with Python 2
Date: Tue, 14 Mar 2017 12:57:55 +0000
Message-ID: <23855.c286412844@nixpkgs.nixlore.dev>
In-Reply-To: <23855@nixpkgs.nixlore.dev>
References: <23855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23855#issuecomment-286412844
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this line does work
```
$ nix-shell -p python2.pkgs.ipython -I nixpkgs=. --run "python -c 'import backports.shutil_get_terminal_size'"
```
but this one doesn't:
```
$ nix-shell -p python2.pkgs.notebook -I nixpkgs=. --run "python -c 'import backports.shutil_get_terminal_size'"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ImportError: No module named shutil_get_terminal_size
```
even though it is there
```
$ nix-store -qR $(nix-build -A  python2.pkgs.notebook) | grep backports
/nix/store/dk6sbn8032p8b6vfxrs1p08ggb6sfgfg-python2.7-backports.ssl_match_hostname-3.5.0.1
/nix/store/wj4rzlll9faxrp2c7m1m10ak8g2n2cap-python2.7-backports_abc-0.4
/nix/store/as2lqqk8xx28nwx58ab7vsw3h4zhd38f-python2.7-backports.shutil_get_terminal_size-1.0.0
```
EDIT:

`ipython` has only one backports package:
```
$ nix-store -qR $(nix-build -A  python2.pkgs.ipython) | grep backports
/nix/store/as2lqqk8xx28nwx58ab7vsw3h4zhd38f-python2.7-backports.shutil_get_terminal_size-1.0.0
```
Namespace packages do function:
```
$ nix-shell -p python2.pkgs.backports_shutil_get_terminal_size python2.pkgs.backports_ssl_match_hostname -I nixpkgs=. --run "python -c 'import backports.shutil_get_terminal_size'"
$ nix-shell -p python2.pkgs.backports_shutil_get_terminal_size python2.pkgs.backports_ssl_match_hostname -I nixpkgs=. --run "python -c 'import backports.ssl_match_hostname'"
```
Changing order of the 2 packages also has no (negative) effect.

What is also weird, is that the following happens also with Python 3:
```
$ nix-shell -p python3.pkgs.notebook -I nixpkgs=. --run "python -c 'import backports.shutil_get_terminal_size'"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ImportError: No module named 'backports.shutil_get_terminal_size'
```
