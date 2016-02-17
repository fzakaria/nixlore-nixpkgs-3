From: "tera-torn" <tera-torn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: passwd root - installs password hash into world-readable /etc/passwd
Date: Wed, 17 Feb 2016 22:14:38 +0000
Message-ID: <13079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13079
X-GitHub-Login: tera-torn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just installed a fresh nixos in a VM - however at the final step of setting the root password i mis-typed the passwords and was dumped back to a shell with no passwd set for root.

OK - so I figured I would just remove the passwd field for root from /etc/{passwd,shadow} as per the usual trick to allow passwordless login. I first tried to chroot to /mnt in order to run passwd root properly but chroot does not work from the live cd :(

After logging in after reboot, I added a user account and messed around a bit, then logged in to root via VT 1 and ran passwd root to set a passwd.

This resulted in an insecure hash being stored in /etc/passwd which of course is world-readable.

Im attaching my unedited /root/.bash_history file to prove I didn't do anything too stupid. I did not mess up the editing of /etc/passwd or /etc/shadow, though I fail to see how even the biggest screw up should result in an insecure hash being stored in /etc/passwd

So I believe this is a real security bug, and I hope others can reproduce it. Please let me know if I can be of further assistance.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13079
