From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mount can't find systemd-ask-password
Date: Fri, 05 Jan 2018 19:10:12 +0000
Message-ID: <33475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33475
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to mount a password-protected CIFS drive on my NixOS system, I get the following error message:

~~~
# mount /mnt/fritz.nas
sh: systemd-ask-password: command not found
~~~

Now, after that error, `mount` proceeds to ask  for a password anyway (probably through some means available as a fallback), but still this doesn't seem right. The requested tool is installed and available in `$PATH`:

~~~
# type -p systemd-ask-password
systemd-ask-password is /run/current-system/sw/bin/systemd-ask-password
~~~

Is it possible that `mount` doesn't have that `$PATH` configured for some reason?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33475
