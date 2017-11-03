From: "dkellner" <dkellner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutt lacking useful default configuration for S/MIME and GnuPG
Date: Fri, 03 Nov 2017 06:52:43 +0000
Message-ID: <31102.c341632425@nixpkgs.nixlore.dev>
In-Reply-To: <31102@nixpkgs.nixlore.dev>
References: <31102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31102#issuecomment-341632425
X-GitHub-Login: dkellner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be due to different versions, at least on my Jessie box some lines are commented-out that are in the `contrib/` version. But I'm personally fine with sourcing the whole thing, too. Just worry about user configuration could easily break the more options we set globally.

```
dkellner@1b2d97fb9b73:~$ cat /etc/Muttrc.d/smime.rc | grep "set crypt_"
#set crypt_autosign = yes
#set crypt_replyencrypt = yes
#set crypt_replysign = yes
#set crypt_replysignencrypted = yes
#set crypt_verify_sig = yes
```
compared to https://anonscm.debian.org/cgit/pkg-mutt/mutt.git/tree/contrib/smime.rc?h=debian/1.5.23-3 .

```
dkellner@1b2d97fb9b73:~$ cat /etc/debian_version
8.9
dkellner@1b2d97fb9b73:~$ dpkg -l | grep mutt
ii  mutt                       1.5.23-3                         amd64        text-based mailreader supporting MIME, GPG, PGP and threading
```
