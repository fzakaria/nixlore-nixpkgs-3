From: "OJFord" <OJFord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement a NixOS module for the Keybase Filesystem
Date: Thu, 09 Feb 2017 21:42:42 +0000
Message-ID: <22603.c278783184@nixpkgs.nixlore.dev>
In-Reply-To: <22603@nixpkgs.nixlore.dev>
References: <22603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22603#issuecomment-278783184
X-GitHub-Login: OJFord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing that is not clear (to me) is how this should behave in a multi-user environment, as I don't think it supports access by different keybase accounts at one mountpoint (but haven't really explored this).

I haven't explored it either, but semi-obviously (and I have tested it) Keybase doesn't let you access e.g. `/keybase/private/ojford` if the logged in (`keybase login`) user is not 'ojford'.

I would *hope* that with multiple users, you just get multiple single-username (KBFS supports sharing with other Keybase users in the form `private/user1,user2`) directories in `keybase/private`. But I don't know.
