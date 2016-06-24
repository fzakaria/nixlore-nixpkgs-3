From: "j1r1k" <j1r1k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Resume from hibernate fails in LVM on LUKS setup
Date: Fri, 24 Jun 2016 18:53:57 +0000
Message-ID: <8803.c228430738@nixpkgs.nixlore.dev>
In-Reply-To: <8803@nixpkgs.nixlore.dev>
References: <8803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8803#issuecomment-228430738
X-GitHub-Login: j1r1k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was facing issues with hibernation using similar configuration. I managed to solve it by explicitly declaring swap device to be used as a resume device

```
boot.resumeDevice = "/dev/disk/by-label/swap";
```
