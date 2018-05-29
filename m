From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] pythonPackages.bcc-python: init at 0.5
Date: Tue, 29 May 2018 18:56:55 +0000
Message-ID: <41196.c392898470@nixpkgs.nixlore.dev>
In-Reply-To: <41196@nixpkgs.nixlore.dev>
References: <41196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41196#issuecomment-392898470
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh are you sure? the PYTHONPATH  was set correctly in a nix-shell:

```console
$ nix-shell -p linuxPackages.bcc
bash: /run/user/1000/env-vars: cannot overwrite existing file
[nix-shell:~/git/nixpkgs]$ echo $PYTHONPATH
/nix/store/d90chi5qw76bbncy4b1b0qb2m065c7yh-bcc-0.5.0/lib/python3.6/site-packages:...
[nix-shell:~/git/nixpkgs]$ python
Python 3.6.5 (default, Mar 28 2018, 10:24:30)
[GCC 7.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import bcc
```
