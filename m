From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: set secure_path with root-installed software only
Date: Wed, 03 Jul 2019 07:51:57 +0000
Message-ID: <64209.c507982462@nixpkgs.nixlore.dev>
In-Reply-To: <64209@nixpkgs.nixlore.dev>
References: <64209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64209#issuecomment-507982462
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like a good idea but I am not sure we have a clear picture of "valid" uses.

For the `mtr` problem you should be using `programs.mtr.enable` anyway….

I have the feeling that we might be able to accept this since we are already breaking so many "standard" assumptions when compared to other Distros (Debian, Fedora, …). It might still be an infinite source of user confusion (paradoxically; it should have been the other way) as it used to work on likely works everywhere else. I am also thinking about stuff like `ruby`, `python`, … "virtualenvs" where sudo might be used seldomly and we do not know about it.

As with any change: We can try and roll back if things are too broken. I would definitely prefer some kind of A/B-Testing for these but we don't have that.
(`nixos.experiements.enable = true;` anyone? :-))
