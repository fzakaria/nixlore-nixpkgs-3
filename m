From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitFull has msmtp not wrapped successfully
Date: Sun, 20 Mar 2016 22:07:45 +0000
Message-ID: <14092.c199043536@nixpkgs.nixlore.dev>
In-Reply-To: <14092@nixpkgs.nixlore.dev>
References: <14092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14092#issuecomment-199043536
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it look for /usr/bin/msmtp by itself? I was under the impression that the user has to tell git where to look:

```
$ cat ~/.gitconfig
...
[sendemail]
    smtpserver = /run/current-system/sw/bin/msmtp
```

(That's how I've configured it.)

I've always thought that a good solution to this would be to let git look in $PATH for msmtp, so that the same .gitconfig file can work on NixOS and any other distro. I never found the energy to suggest that upstream though. :-)
