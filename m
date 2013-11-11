From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpa_cli does not work out of the box with live CDs
Date: Mon, 11 Nov 2013 21:23:20 +0000
Message-ID: <1204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1204
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the network working when installing NixOS is very important.

However when booting from at least the minimal ISO you cannot configure the wireless network from wpa_cli.  Instead you are greeted with the error:

Could not connect to wpa_supplicant: (null) - re-trying.

One work around is to add the following line to the /etc/wpa_supplicant.conf file:

ctrl_interface=DIR=/var/run/wpa_supplicant GROUP=wheel

And then do 

systemctl restart wpa_supplicant.

It would be good if the /etc/wpa_supplicant.conf file on the live CD already contained this stanza, or better yet, if wpa_supplciant was compiled to include ctrl_interface support even without a wpa_supplicant.conf file.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1204
