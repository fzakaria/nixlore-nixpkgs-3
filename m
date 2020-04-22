From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling dconf doesn't create /etc/dconf/db
Date: Wed, 22 Apr 2020 22:59:54 +0000
Message-ID: <85546.c618082712@nixpkgs.nixlore.dev>
In-Reply-To: <85546@nixpkgs.nixlore.dev>
References: <85546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85546#issuecomment-618082712
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find it curious that the system db is needed. Quoting from the [dconf manual](https://developer.gnome.org/dconf/unstable/dconf-overview.html):

> If the `DCONF_PROFILE` environment variable is unset and the "user" profile can not be opened, then the effect is as if the profile was specified by this file:
> 
> ```
> user-db:use
> ```
> 
> That is, the user's personal database is consulted and there are no system settings.

Though, I think running `dconf update` when `/etc` is built would be nice so we could create dconf databases using `environment.etc` until #54150 is implemented.
