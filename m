From: "krgn" <krgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox VMs cause hard lockups with linux 3.18(?)
Date: Sun, 20 Sep 2015 12:09:15 +0000
Message-ID: <9912.c141781873@nixpkgs.nixlore.dev>
In-Reply-To: <9912@nixpkgs.nixlore.dev>
References: <9912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9912#issuecomment-141781873
X-GitHub-Login: krgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reliably reproduce the problem starting first a win7 instance and then firing up chromium. My setup is:

```
➜  ~ uname -a
Linux pong 3.18.21 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64 GNU/Linux
```

with latest nvidia on the unstable channel.

EDIT: 
This must be related to direct rendering/OpenGL somehow; starting `glxinfo` also locks up my machine every time. Is this behavior related? Should I open another issue?
