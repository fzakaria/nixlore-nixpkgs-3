From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: clean up old versions of packages
Date: Tue, 02 May 2017 07:22:33 +0000
Message-ID: <25375.c298522597@nixpkgs.nixlore.dev>
In-Reply-To: <25375@nixpkgs.nixlore.dev>
References: <25375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25375#issuecomment-298522597
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requarding Django : the ideal solution would be to only maintain Django-1.11, which is the last LTS release (since 1 month).

- Django 1.9 is officially not maintained since april so it would make sense to drop it.
- Django 1.6 is officially not maintained since april 2015 so we should drop it.
- Django 1.10 will be maintained until the end of the year. It would be preferable to not have it in 17.09 since it will not be maintained for entire lifetime of this nixos release.
- Django 1.8 will be maintained upstream until the end of 2018 so there is no objection keeping it.

I’ll have a look at the various versions that could be dropped, bet they have all been kept because they are referenced by other derivations. I’ll review this ASAP.
