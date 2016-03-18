From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not gpg-sign git commits as git doesn't find `gpg`
Date: Fri, 18 Mar 2016 09:53:00 +0000
Message-ID: <12551.c198285161@nixpkgs.nixlore.dev>
In-Reply-To: <12551@nixpkgs.nixlore.dev>
References: <12551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12551#issuecomment-198285161
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this error:
```
/tmp$ nix-shell --pure -p gnupg1 -p git

[nix-shell:/tmp]$ mkdir test

[nix-shell:/tmp]$ cd test

[nix-shell:/tmp/test]$ git init .
Initialized empty Git repository in /tmp/test/.git/

[nix-shell:/tmp/test]$ echo Hello, World. >README

[nix-shell:/tmp/test]$ git add .

[nix-shell:/tmp/test]$ git commit -S -m "test"

... gpg-agent pops up a Window and asks for my pass phrase ...

[master (root-commit) db8feb6] test
 1 file changed, 1 insertion(+)
 create mode 100644 README

[nix-shell:/tmp/test]$ git log --show-signature
commit db8feb6c1d246e536681c2fee304a476bb3fa44c
gpg: Signature made Fri 18 Mar 2016 10:48:36 AM CET using RSA key ID 99089D72
gpg: Good signature from "Peter Simons <simons@cryp.to>" [ultimate]
Author: Peter Simons <simons@cryp.to>
Date:   Fri Mar 18 10:48:36 2016 +0100

    test
```
I believe that you're mixing up GnuPG 2.0 and 2.1 somehow. I.e. note that `gnupg1` wraps the 2.0.x version by default, and in your initial message you said that you're using 2.1.x. Maybe that's part of the problem. Anyway, I'm pretty sure that the issue is caused by your _configuration_, and not by a bug in Nixpkgs.
