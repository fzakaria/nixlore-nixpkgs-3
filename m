From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot set up Thunderbird with Gmail on one NixOS machine (but can on another one)
Date: Sun, 29 Jan 2017 10:37:12 +0000
Message-ID: <22229.c275905854@nixpkgs.nixlore.dev>
In-Reply-To: <22229@nixpkgs.nixlore.dev>
References: <22229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22229#issuecomment-275905854
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry for this confusing report, i do not understand what is going on.

I just tried again setting up Gmail in Thunderbird in a fresh NixOS account, and it worked. The pop up window which was blank yesterday now had a Gmail login prompt.  I did it all with `strace`, here is the output of `cat thunderbird.log | grep '/usr/'`:
```
stat("/usr/tmp", 0x7ffeae5882b0)        = -1 ENOENT (No such file or directory)
access("/usr/share/mozilla/extensions/{3550f703-e582-4d05-9a08-453d09bdfdc6}", F_OK) = -1 ENOENT (No such file or directory)
access("/usr/lib/mozilla/extensions/{3550f703-e582-4d05-9a08-453d09bdfdc6}", F_OK) = -1 ENOENT (No such file or directory)
open("/usr/share/locale/locale.alias", O_RDONLY) = -1 ENOENT (No such file or directory)
access("/usr/lib/mozilla/plugins", F_OK) = -1 ENOENT (No such file or directory)
```

I would still appreciate any indication about how to debug Thunderbird malfunction in the shared NixOS/Ubuntu user account.
