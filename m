From: "dkg" <dkg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: apply patch to allow import of key updates without user ids
Date: Fri, 28 Feb 2020 16:23:20 +0000
Message-ID: <80266.c592587837@nixpkgs.nixlore.dev>
In-Reply-To: <80266@nixpkgs.nixlore.dev>
References: <80266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80266#issuecomment-592587837
X-GitHub-Login: dkg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there -- i'm the most active GnuPG maintainer in debian.  just wanted to weigh in here to corroborate @valodim's analysis and the attached patches in case that's useful.

The default keyserver is used for `gpg --refresh`, which is typically used to retrieve revocation information and new subkeys.  `keys.openpgp.org` is entirely capable of distributing those updates, but without the changes listed here, GnuPG will ignore those updates, even though they are cryptographically verifiable.

This change is an important one, and should be [applied upstream](https://dev.gnupg.org/T4393).  But given upstream's inexplicable delay, those of us who redistribute GnuPG are obliged to fix it for our users.
