From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gVim does not recognise dead keys (for accents and diacritics)
Date: Fri, 03 Mar 2017 14:15:16 +0000
Message-ID: <23442.c283963571@nixpkgs.nixlore.dev>
In-Reply-To: <23442@nixpkgs.nixlore.dev>
References: <23442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23442#issuecomment-283963571
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c, thanks for sharing your experience, where exactly did you set it?  I have just tried
```shell
export GTK_IM_MODULE=xim
gvim -f
```
but it worked the same.

What is `GTK_IM_MODULE=xim` supposed to do? I didn't find much documentation on it right away, but i found a [report](http://unix.stackexchange.com/questions/265042/gtk-im-module-xim-breaks-dead-keys-in-gtk-and-qt-applications) that this option can actually break dead keys.

In any case, not working by default looks like a bug to me.
