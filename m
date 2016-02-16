From: "kklas" <kklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: imsm raid 1 cannot mount properly
Date: Tue, 16 Feb 2016 23:10:51 +0000
Message-ID: <13058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13058
X-GitHub-Login: kklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using intel 'fake' raid 1 array on /home partition on nixos and I cannot boot into the system properly - I get that maintenance screen.
After some thinkering I found out it's because the raid 1 /home partition can only be mounted as read only, and probably there are other problems with mounting it.

I stumbled into this thread for arch linux: 
https://bbs.archlinux.org/viewtopic.php?id=137058
and running the command mdmon md127  as in the thread fixes my problem.
I can then mount the partition as I would normally be able to, with no problems.

So the solution should be as in the thread - to add  /sbin/mdmon to initrd. But how do I do that on NixOS?

Also, as per arch solution: "you have to make sure that before the last poweroff/reboot command in the shutdown process, the raid mounts are all at least remounted as read-only"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13058
