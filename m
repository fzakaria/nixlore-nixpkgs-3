From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pinentry: add GNOME frontend
Date: Tue, 18 Jul 2017 21:48:40 +0000
Message-ID: <27468.c316208224@nixpkgs.nixlore.dev>
In-Reply-To: <27468@nixpkgs.nixlore.dev>
References: <27468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27468#issuecomment-316208224
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Oh, I forgot I have created `$HOME/.gnupg/gpg-agent.conf` when I have been using Arch. After deleting the file, the GNOME pinentry is recognized correctly.

---

Now, do you have any idea why Travis Darwin build fails?
```
clang++ -DHAVE_CONFIG_H -I. -I..  -I/nix/store/cl2v73fvsmschkrhmxllddhdml76r6aj-libsecret-0.18.5-dev/include/libsecret-1 -I/nix/store/m4ppjkkda89wfkgsdky62ffd5hp0zqv1-glib-2.52.1-dev/include/glib-2.0 -I/nix/store/07ynsgd6v3rbg8llpp80h40nhmh894ak-glib-2.52.1/lib/glib-2.0/include -I/nix/store/ss1jg7g9k96v9bakxlls7diwkxrk6pqx-libassuan-2.4.3-dev/include -I/nix/store/k9xcjc4d1c3lh41s6yagdwdvnf7w71s3-libgpg-error-1.27-dev/include -I/nix/store/k9xcjc4d1c3lh41s6yagdwdvnf7w71s3-libgpg-error-1.27-dev/include  -I.. -I../secmem  -I../pinentry -Wall -DQT_SHARED -I/nix/store/vqdnc4x1qvdlmggkpnvh15rqdc6wbw06-qt-4.8.7/include -I/nix/store/vqdnc4x1qvdlmggkpnvh15rqdc6wbw06-qt-4.8.7/include/QtGui -I/nix/store/vqdnc4x1qvdlmggkpnvh15rqdc6wbw06-qt-4.8.7/include -I/nix/store/vqdnc4x1qvdlmggkpnvh15rqdc6wbw06-qt-4.8.7/include/QtCore -g -O2 -c -o pinentrydialog.o pinentrydialog.cpp

In file included from pinentrydialog.cpp:25:

./pinentrydialog.h:28:10: fatal error: 'QDialog' file not found

#include <QDialog>
```
