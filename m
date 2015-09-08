From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox and VLC segfaults related to QT_PLUGIN_PATH
Date: Tue, 08 Sep 2015 21:42:56 +0000
Message-ID: <9732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9732
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't figured out why this happens but I can reliably get a segfault with the following steps:
1. Boot
2. Start VirtualBox
3. Start a Virtual machine

It fails with a segfault (e.g. VirtualBox[1489]: segfault at 7fb96e79f7d0 ip 00007fb96e79f7d0 sp 00007ffd2ac39df8 error 14 in VBoxPuelMain.so[7fb96e9a6000+8000])

Interestingly VLC will also now segfault (I can add an example later, but it often refers to libXft.so)

I noticed that #5508 mentioned QT_PLUGIN_PATH, and although I don't seem to have anything which would add extra Qt plugins in my user or root profiles, running the following works:

`QT_PLUGIN_PATH= vlc`

After running that once, I can now start the virtual machine, and run vlc again without unsetting QT_PLUGIN_PATH.

The following sequence also works:
1. Boot
2. Start VLC (without unsetting QT_PLUGIN_PATH)
3. Start VirtualBox
4. Start a Virtual machine

I'm running KDE5 (KDE4 is not enabled), on 16.03pre68239.bd84eba and I've tried VirtualBox 5.0.0 with and without the Extensions.

My root user profile has the following installed:
artha-1.0.3
handbrake-0.9.9
jmtpfs-0.5
libreoffice-4.0.5.2
stalonetray-0.8.1
wordnet-3.0

My user profile has the following installed:
artha-1.0.3 (GTK thesaurus)

Will I add a core dump or collect more info?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9732
