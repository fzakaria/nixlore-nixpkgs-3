From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git has an undeclared runtime dependency on ssh
Date: Thu, 12 Jun 2014 11:04:48 +0000
Message-ID: <1923.c45878608@nixpkgs.nixlore.dev>
In-Reply-To: <1923@nixpkgs.nixlore.dev>
References: <1923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1923#issuecomment-45878608
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two places.

One is in connect.c where it reads GIT_SSH and then does`if(! ssh) ssh = "ssh";`

Another is in git-gui where it does more or less the same, but in TCL.

```
     set ssh ssh
     if {[info exists env(GIT_SSH)]} {
             set ssh $env(GIT_SSH)
     }
```
