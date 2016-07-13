From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Wed, 13 Jul 2016 12:51:16 +0000
Message-ID: <16752.c232345155@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-232345155
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The "no text" problem went away with Oracle JDK 8, I guess it works on NixOS due to some supporting environment variables.

On NixOS I can run android-studio in a _very_ minimal environment, and still have text:

```
$ env -i DISPLAY=$DISPLAY ./result/bin/android-studio
```

However, on Ubuntu I got exactly what you did, @phunehehe. No text. Searched the web and found that this works (Ubuntu + Nix):

```
$ _JAVA_OPTIONS='-Dawt.useSystemAAFontSettings=on -Dswing.aatext=true' android-studio
```

(Ref. https://wiki.archlinux.org/index.php/java#Tips_and_tricks)
