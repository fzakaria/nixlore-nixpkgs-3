From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: crontab not able to read a user crontab from a file
Date: Wed, 06 May 2015 16:20:45 +0000
Message-ID: <7730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7730
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been reported on the mailinglist previously and it also doesn't work for me:

http://lists.science.uu.nl/pipermail/nix-dev/2014-September/014120.html
```
[vagrant@nixos-14_12-i686:~]$ crontab  /home/vagrant/deployment/work/crontab/crontab
cannot chdir(/var/cron), bailing out.
/var/cron: Permission denied
```
There is a temporary change of the UID when passing a file and I guess this fails to switch back. If you pass the file via stdin, everything is fine
```
[vagrant@nixos-14_12-i686:/var/setuid-wrappers]$ crontab - <  /home/vagrant/deployment/work/crontab/crontab
```
I'm not sure which variation of HAVE_SAVED_UIDS is in place and why it doesn't fail hard switching back. Sounds like it's accidentally switching back to the wrong UIDs.

Help? :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7730
