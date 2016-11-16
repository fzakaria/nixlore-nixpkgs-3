From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect Home Directory Permissions
Date: Wed, 16 Nov 2016 12:15:53 +0000
Message-ID: <10888.c260931920@nixpkgs.nixlore.dev>
In-Reply-To: <10888@nixpkgs.nixlore.dev>
References: <10888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10888#issuecomment-260931920
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix would be to create intermediate paths (in this case /home/foo/username) with less strict permissions.

I wanted to see what `useradd` does and:

```
$ sudo useradd -d /home/foo/username -m foo
[sudo] password for ielectric: 
useradd: cannot create directory /home/foo/username
```
