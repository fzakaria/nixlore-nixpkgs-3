From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyre: init at 0.0.8
Date: Sat, 21 Jul 2018 21:25:34 +0000
Message-ID: <43212.c406824442@nixpkgs.nixlore.dev>
In-Reply-To: <43212@nixpkgs.nixlore.dev>
References: <43212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43212#issuecomment-406824442
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, that's interesting. I have 

```
$ stat /etc/localtime 
  File: /etc/localtime -> /etc/zoneinfo/Europe/London
$ uname -a
Linux nixos 4.15.18 #1-NixOS SMP Thu Apr 19 06:55:13 UTC 2018 x86_64 GNU/Linux
```
A quick google didn't tell me whether a system without `/etc/localtime` is a reasonable system. If it is I think we should report this upstream (though I'm also not sure to which specific module)
