From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Font looks different + really bad kerning
Date: Fri, 15 Jul 2016 10:22:22 +0000
Message-ID: <16978.c232916406@nixpkgs.nixlore.dev>
In-Reply-To: <16978@nixpkgs.nixlore.dev>
References: <16978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16978#issuecomment-232916406
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it does! Now all text look like it used to. Thanks!

```
sudo rm -rf /etc/fonts*
sudo nixos-rebuild [...]
reboot
```

After this, /etc/fonts.tmp is no more, only /etc/fonts:

```
$ ls -l /etc/fonts*
lrwxrwxrwx 1 root root 17 juli  15 12:19 /etc/fonts -> /etc/static/fonts
```
