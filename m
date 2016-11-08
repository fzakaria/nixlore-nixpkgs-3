From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quiterss: init at 0.18.4
Date: Tue, 08 Nov 2016 10:58:16 +0000
Message-ID: <20245.c259107377@nixpkgs.nixlore.dev>
In-Reply-To: <20245@nixpkgs.nixlore.dev>
References: <20245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20245#issuecomment-259107377
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using `wrapQtProgram` is a very good idea. i would encourage to do so since i had (and have) lots of problems with `QT_PLUGIN_PATH`.
for instance VLC and VirtualBox fail a lot. after a while they sometimes start working and they would always start working if i start them with:

```
QT_PLUGIN_PATH="" vlc
```
