From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot hangs with encrypted home and plasma
Date: Thu, 04 Oct 2018 04:29:58 +0000
Message-ID: <47577.c426881772@nixpkgs.nixlore.dev>
In-Reply-To: <47577@nixpkgs.nixlore.dev>
References: <47577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47577#issuecomment-426881772
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is only an issue only if the user's home directory is encrypted in a way where it's not being unlocked in early boot, right? (I don't know your setup, I'm assuming some kind of unlock-with-PAM thing, right?)

Correct, basically a ```dm-crypt``` volume per user mounted on ```/home/$USER``` during login by ```users.users.USER.cryptHomeLuks = true;``` and ```pam.mount.enable = true;```. It's a fairly standard setup for laptops. 

But in any case, it should be OK now with the PR above.
