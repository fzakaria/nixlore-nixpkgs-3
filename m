From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passwd root - installs password hash into world-readable /etc/passwd
Date: Thu, 18 Feb 2016 20:23:10 +0000
Message-ID: <13079.c185898599@nixpkgs.nixlore.dev>
In-Reply-To: <13079@nixpkgs.nixlore.dev>
References: <13079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13079#issuecomment-185898599
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tera-torn as you found out yourself, this is not a bug but a feature. This only did happen because you edited /etc/passwd in the first place. The default was, that /etc/passwd contained 'x' in the password field and the password's hash was stored in /etc/shadow. This behaviour is properly documented in the applicable man pages, as is the one you've just found. Having said this, I really don't know what your are getting at. You accurately described intended behaviour. The 'screw up', as you call it, took you to have root access to file you knew was privileged and sensitive. Well, you can do any sorts of 'screw ups' with a working root account, try 'rm -rf /' for starters. I'm really sorry for your confusion, but there is no bug here to fix.

As a side note, a hash value is secure by nature (the ones we are talking about in /etc/passwd). It is meant to be easily seen by third parties such that they can verify your authenticity. A hash value in /etc/passwd does not reveal the password of your account. It is feared to be less secure though, as an attacker could run brute-force attacks against the hash to find possible "cleartext passwords" for the public hash. Although it is very unlikely to find it, it is seen as a good security practice to not store the hashes publicly nowadays.
