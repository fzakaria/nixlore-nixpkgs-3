From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PyQwt which installs into PyQt4 but fails because of cyclic dependencies
Date: Tue, 11 Nov 2014 12:16:16 +0000
Message-ID: <4904.c62538998@nixpkgs.nixlore.dev>
In-Reply-To: <4904@nixpkgs.nixlore.dev>
References: <4904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4904#issuecomment-62538998
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here is a copy of what i've sent to gmane.comp.graphics.qwt.python

#

hi,

i'm struggling with packaging PyQwt on NixOS for almost 2 years now! initially i spent a few days on NixOS python specific packaging and then gave up since i didn't understand the problem back then. now after a very long time i came back to the issue, again because i want to package tinkerforge's brickv on NixOS, and found that this is not necessarily a NixOS specific problem at all.

# what is the problem

PyQwt requires PyQt4 as a build time dependency but then, after it is built, it does install into the PyQt4's directory.

so one might ask:
why is that a problem, it works on most linux distributions? and why should one care for NixOS?

one could answer:
in fact, this is a problem for most package managers and not limited to NixOS, as you will have trouble distinguishing what to do with a directory which has files from different packages in it. this has always been a problem and will continue to be one if we don't address the problems creating them in the first place. but it is true, that on NixOS it is a no-go, as it just can't be done in any pure way - so we are in the greatest pain!

# how can it be solved

we need to split PyQwt from PyQt4 in a way that one writes:
```
import Qwt5 as Qwt
from Qwt import *
```
instead of
```
import PyQt4.Qwt5 as Qwt
from Qwt import *
```
this requires not only reworking the library but also all programs using PyQwt to be changed, for obvious reason.
i'm not a python developer and i don't have an idea how much work that would involve but i think that this is the only way to address this problem properly.

this email is a RFC, so please give me feedback!

thanks in advance.

regards,
joachim schiele

# experiments with rewriting PyQt4.Qwt5 to Qwt5

ps: a typical loader on NixOS looks like this:

#! /nix/store/j9z585f73bl8i5r0q9pvzwanc7xh5fns-bash-4.2-p51/bin/bash -e
export PYTHONPATH=/nix/store/6l1bvljpy8gazlsw2aw9skwwp4pmvyxw-python-2.7.8/lib/python2.7/site-packages:/nix/store/lz6vi6ll8slci5adymvf8zlvi442rwnf-PyQt-x11-gpl-4.10.2/lib/python2.7/site-packages:/nix/store/dk9sw208pn6nlp5pa49fd1n62icik1wp-sip-4.14.7/lib/python2.7/site-packages:/nix/store/qkrwcxyam75s25gg9c61gs64ajqfzih3-python2.7-pyopengl-3.0.2/lib/python2.7/site-packages:/nix/store/zdvmpym1344ci8zm3qj5dy55fhy3f5vi-python2.7-PIL-1.1.7/lib/python2.7/site-packages:/nix/store/nl1a9l53z751mkjxd0jmbs6ys8irkkra-python-recursive-pth-loader-1.0/lib/python2.7/site-packages:/nix/store/4vgn315a97ji99v04q8j1dfqij4ngm4k-python2.7-pyqwt-5.2.0/lib/python2.7/site-packages:/nix/store/rdcc46c1l5fvdwah6y35lsphi5xb1l2b-python2.7-numpy-1.8.2/lib/python2.7/site-packages:/nix/store/8pihq8nqknh2zl3hy0kwi9rqkl3gdzrq-python2.7-pyserial-2.7/lib/python2.7/site-packages:/nix/store/y1x68w5c2xspkcvdlbig9lypqwqkrh02-python2.7-setuptools-5.8/lib/python2.7/site-packages${PYTHONPATH:+:}$PYTHONPATH
export PATH=/nix/store/8xzm44904apqsdwq29dykv325g4zhzrp-brickv-2.1.2/bin:/nix/store/6l1bvljpy8gazlsw2aw9skwwp4pmvyxw-python-2.7.8/bin:/nix/store/lz6vi6ll8slci5adymvf8zlvi442rwnf-PyQt-x11-gpl-4.10.2/bin:/nix/store/dk9sw208pn6nlp5pa49fd1n62icik1wp-sip-4.14.7/bin:/nix/store/zdvmpym1344ci8zm3qj5dy55fhy3f5vi-python2.7-PIL-1.1.7/bin:/nix/store/rdcc46c1l5fvdwah6y35lsphi5xb1l2b-python2.7-numpy-1.8.2/bin:/nix/store/8pihq8nqknh2zl3hy0kwi9rqkl3gdzrq-python2.7-pyserial-2.7/bin:/nix/store/y1x68w5c2xspkcvdlbig9lypqwqkrh02-python2.7-setuptools-5.8/bin${PATH:+:}$PATH
exec /nix/store/8xzm44904apqsdwq29dykv325g4zhzrp-brickv-2.1.2/share/.main.py-wrapped "${extraFlagsArray[@]}" "$@"

## so i tried to separate PyQwt from PyQt4:

in an experiment i applied this code to PyQwt5.2.0:
```
  # rename from PyQt4.Qwt5 to Qwt5 (since we don't install it into the PyQt4 store path!
  find . -name \*.py | while read i
  do
    sed -i -e "s|PyQt4.Qwt5|Qwt5|" $i
  done
  # rename from PyQt4.Qwt5 to Qwt5 (since we don't install it into the PyQt4 store path!
  find . -name \*.sip | while read i
  do
    sed -i -e "s|PyQt4.Qwt5|Qwt5|" $i
  done
```
but loading an example program i get this:

joachim@lenovo-t530 ...a5v2lw-python2.7-pyqwt-5.2.0/examples % ./CPUplot.py
Traceback (most recent call last):
File "/nix/store/pixq2iwdj56fk8x78r3gmnzzz qa5v2lw-python2.7-pyqwt-5.2.0/examples/.CPUplot.py-wrapped", line 11, in <module>
import Qwt5 as Qwt
File "/nix/store/pixq2iwdj56fk8x78r3gmnzzzqa5v2lw-python2.7-pyqwt-5.2.0/lib/python2.7/site-packages/Qwt5/**init**.py", line 32, in <module>
from Qwt import *
SystemError: dynamic module not initialized properly

i think that i created the same issue as mentioned in this cairo related posting:
http://lists.cairographics.org/archives/cairo/2013-May/024334.html

so my changes are incomplete at best ;-)
someone from irc.freenode.net#python mentioned that this would require quite some effort to be implemented.

details here:
https://gist.github.com/qknight/56abc0fcdb59a017395c
https://github.com/qknight/nixpkgs/commits/brickv-2.1.1
