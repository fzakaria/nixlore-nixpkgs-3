From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot set up Thunderbird with Gmail on one NixOS machine (but can on another one)
Date: Sun, 29 Jan 2017 10:08:06 +0000
Message-ID: <22229.c275904587@nixpkgs.nixlore.dev>
In-Reply-To: <22229@nixpkgs.nixlore.dev>
References: <22229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22229#issuecomment-275904587
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My NixOS and Ubuntu live on separate partitions, which are normally not even mounted simultaneously.  User directories are also on a separate `/home` partition.  I really doubt there could be interaction for a fresh NixOS user account.

I tried to run `cat thunderbird.log | grep '/usr/'` after using `strace` in the *shared* account, here is the output:
```
stat("/usr/tmp", 0x7fff0fd54cb0)        = -1 ENOENT (No such file or directory)
access("/usr/share/mozilla/extensions/{3550f703-e582-4d05-9a08-453d09bdfdc6}", F_OK) = -1 ENOENT (No such file or directory)
access("/usr/lib/mozilla/extensions/{3550f703-e582-4d05-9a08-453d09bdfdc6}", F_OK) = -1 ENOENT (No such file or directory)
open("/usr/share/locale/locale.alias", O_RDONLY) = -1 ENOENT (No such file or directory)
access("/usr/lib/mozilla/plugins", F_OK) = -1 ENOENT (No such file or directory)
```

I will try to do it later in the fresh NixOS user account too.
