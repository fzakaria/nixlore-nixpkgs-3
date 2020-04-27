From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to bind mount on certain hard drives
Date: Mon, 27 Apr 2020 16:09:06 +0000
Message-ID: <67465.c620082504@nixpkgs.nixlore.dev>
In-Reply-To: <67465@nixpkgs.nixlore.dev>
References: <67465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67465#issuecomment-620082504
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be some mount flag is messing things up? Maybe try:

```
mount | grep /mnt
```

I wonder if we are hitting some inodes limit?
