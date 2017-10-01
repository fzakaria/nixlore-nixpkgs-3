From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome: can't edit user profile
Date: Sun, 01 Oct 2017 13:55:31 +0000
Message-ID: <10025.c333378222@nixpkgs.nixlore.dev>
In-Reply-To: <10025@nixpkgs.nixlore.dev>
References: <10025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10025#issuecomment-333378222
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can set profile picture using the Control Center just fine on NixOS with GNOME 3.24, modulo #29983.

Regarding the real name setting, the problem is Control Center does not check if the real name was changed. It should display an error message on failure. Unfortunately, `libaccountsservice` does not return errors on failure: 
https://lazka.github.io/pgi-docs/AccountsService-1.0/classes/User.html#AccountsService.User.set_real_name

We need to convince libaccountsservice maintainers to add functions with error handling and then convince gnome-control-center to use those methods.

Edit: I filed bugs [for Control Center](https://bugzilla.gnome.org/show_bug.cgi?id=788396) and [for accounts service](https://bugs.freedesktop.org/show_bug.cgi?id=103055).
