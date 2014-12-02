From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `~/.profile` never gets called
Date: Tue, 02 Dec 2014 12:28:23 +0000
Message-ID: <5200.c65223857@nixpkgs.nixlore.dev>
In-Reply-To: <5200@nixpkgs.nixlore.dev>
References: <5200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5200#issuecomment-65223857
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're indeed right. I concur that `.profile` is indeed sourced by login shell and that `.bashrc` is sourced by my current shell. So knowing that, a solution was to have the following `.bashrc`:

``` .bash
#!/bin/sh

if [ -e $HOME/.profile ] 
then
    . $HOME/.profile
fi
```

I realize that I'm used to get this kind of behavior when I use a Ubuntu distro whose
shell default behavior is to call `.profile` which in turn calls `.bashrc` if shell is bash. I'm not sure
what is the usual behavior for other distros in that regard.
