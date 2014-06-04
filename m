From: "pjotrp" <pjotrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not figure out user name in building nix itself (1.6.1 and 1.7)
Date: Wed, 04 Jun 2014 14:19:57 +0000
Message-ID: <2825.c45096259@nixpkgs.nixlore.dev>
In-Reply-To: <2825@nixpkgs.nixlore.dev>
References: <2825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2825#issuecomment-45096259
X-GitHub-Login: pjotrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it is pam using LDAP. With that in mind I found installing and running nscd fixes it! This was the hint:
https://bugs.launchpad.net/ubuntu/+source/likewise-open5/+bug/513376

As ENV[USER] is available I suggest we use $USER when getpwuid fails. Anything against that?
