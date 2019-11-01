From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing LVM snapshot hangs in semop() syscall
Date: Fri, 01 Nov 2019 22:14:06 +0000
Message-ID: <71701.c548968645@nixpkgs.nixlore.dev>
In-Reply-To: <71701@nixpkgs.nixlore.dev>
References: <71701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71701#issuecomment-548968645
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using this workaround in my backup script now:

```
timeout 1m lvremove [..] || lvremove [..]
```
